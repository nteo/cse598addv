// Shared helpers: one APB write / read, with a uvm_info per transaction
class apb_matmul_base_seq extends uvm_sequence#(apb_master_seq_item);
	`uvm_object_utils(apb_matmul_base_seq)

	localparam bit [7:0] REG_CTRL   = 8'h00,  REG_STATUS = 8'h04,
	                     REG_A_TOP  = 8'h08,  REG_A_BOT  = 8'h0C,
	                     REG_B_LEFT = 8'h10,  REG_B_RIGHT= 8'h14,
	                     REG_C_TOP  = 8'h18,  REG_C_BOT  = 8'h1C,
	                     REG_SA_TOP = 8'h20,  REG_SA_BOT = 8'h24,
	                     REG_SB_LEFT= 8'h28,  REG_SB_RIGHT=8'h2C,
	                     REG_SC_TOP = 8'h30,  REG_SC_BOT = 8'h34,
	                     REG_FLAGS  = 8'h38;

	function new(string name = "apb_matmul_base_seq");
		super.new(name);
	endfunction

	task apb_write(bit [`ADDR_WIDTH-1:0] reg_addr, bit [`DATA_WIDTH-1:0] wdata);
		apb_master_seq_item tr = apb_master_seq_item::type_id::create("wr_tr");
		start_item(tr);
		if (!tr.randomize() with { addr == reg_addr; data == wdata;
		                           apb_tr == apb_master_seq_item::WRITE; })
			`uvm_fatal(get_type_name(), "randomize failed")
		tr.print();
		finish_item(tr);
		`uvm_info(get_type_name(), $sformatf("APB WRITE addr=0x%0h data=0x%0h", reg_addr, wdata), UVM_LOW)
	endtask

	task apb_read(bit [`ADDR_WIDTH-1:0] reg_addr, output logic [`DATA_WIDTH-1:0] rdata);
		apb_master_seq_item tr = apb_master_seq_item::type_id::create("rd_tr");
		start_item(tr);
		if (!tr.randomize() with { addr == reg_addr; apb_tr == apb_master_seq_item::READ; })
			`uvm_fatal(get_type_name(), "randomize failed")
		tr.print();
		finish_item(tr);                  // driver fills tr.data from PRDATA
		rdata = tr.data;
		`uvm_info(get_type_name(), $sformatf("APB READ  addr=0x%0h data=0x%0h", reg_addr, rdata), UVM_LOW)
	endtask
endclass

// Sequence 1: program addresses and strides, then write start
class apb_matmul_cfg_seq extends apb_matmul_base_seq;
	`uvm_object_utils(apb_matmul_cfg_seq)
	bit [9:0] base   = 0;      // same values as Lab 3: configure(0, 1)
	bit [7:0] stride = 1;

	function new(string name = "apb_matmul_cfg_seq");
		super.new(name);
	endfunction

	task body();
        apb_write(REG_A_TOP, base);    apb_write(REG_A_BOT, base);
        apb_write(REG_B_LEFT, base);   apb_write(REG_B_RIGHT, base);
        apb_write(REG_C_TOP, base);    apb_write(REG_C_BOT, base);
        apb_write(REG_SA_TOP, stride);    apb_write(REG_SA_BOT, stride);
        apb_write(REG_SB_LEFT, stride);   apb_write(REG_SB_RIGHT, stride);
        apb_write(REG_SC_TOP, stride);    apb_write(REG_SC_BOT, stride);
		apb_write(REG_CTRL, 8'h01);  // start
	endtask
endclass

// Sequence 2: poll STATUS until done (bit 0), with a timeout
class apb_matmul_poll_seq extends apb_matmul_base_seq;
	`uvm_object_utils(apb_matmul_poll_seq)
	int unsigned max_polls = 400;	// timeout after this many polls

	function new(string name = "apb_matmul_poll_seq");
		super.new(name);
	endfunction

	task body();
		logic [`DATA_WIDTH-1:0] st;	// st[0] is done
		int unsigned polls = 0;
		do begin
			apb_read(REG_STATUS, st);
			polls++;
		end while (st[0] === 1'b0 && polls < max_polls);

		if (st[0] === 1'b0)
			`uvm_error(get_type_name(), $sformatf("timeout: done not set after %0d polls", polls))
		else begin
			`uvm_info(get_type_name(), $sformatf("done after %0d polls, STATUS=0x%0b", polls, st), UVM_LOW)
			apb_read(REG_FLAGS, st);
			`uvm_info(get_type_name(), $sformatf("FLAGS=0x%0b", st), UVM_LOW)
		end
	endtask
endclass