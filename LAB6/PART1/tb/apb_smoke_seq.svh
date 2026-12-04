class apb_smoke_seq extends uvm_sequence#(apb_master_seq_item);
	`uvm_object_utils(apb_smoke_seq)

	function new(string name = "apb_smoke_seq");
		super.new(name);
	endfunction

	task body();
		apb_master_seq_item tr;

		// ---- one WRITE: A-top address register (0x08) = 0x0123 ----
		tr = apb_master_seq_item::type_id::create("wr_tr");
		start_item(tr);
		if (!tr.randomize() with { addr == 8'h08; data == 16'h0123;
		                           apb_tr == apb_master_seq_item::WRITE; })
			`uvm_fatal("SMOKE", "randomize failed")
		finish_item(tr);
		`uvm_info("SMOKE", $sformatf("WROTE addr=%0h data=%0h", tr.addr, tr.data), UVM_LOW)

		// ---- one READ of the same register ----
		tr = apb_master_seq_item::type_id::create("rd_tr");
		start_item(tr);
		if (!tr.randomize() with { addr == 8'h08; apb_tr == apb_master_seq_item::READ; })
			`uvm_fatal("SMOKE", "randomize failed")
		finish_item(tr);      // the driver fills tr.data from PRDATA
		if (tr.data == 16'h0123)
			`uvm_info("SMOKE", $sformatf("READ BACK OK: %0h", tr.data), UVM_LOW)
		else
			`uvm_error("SMOKE", $sformatf("READ MISMATCH: got %0h, expected 0123", tr.data))
	endtask
endclass