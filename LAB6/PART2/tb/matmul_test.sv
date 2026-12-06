class matmul_test extends uvm_test;
		`uvm_component_utils(matmul_test)

		matmul_env env;
        virtual matmul_mem_if a_top_mem_if;
        virtual matmul_mem_if a_bottom_mem_if;
        virtual matmul_mem_if b_left_mem_if;
        virtual matmul_mem_if b_right_mem_if;
        virtual matmul_mem_if c_top_mem_if;
        virtual matmul_mem_if c_bottom_mem_if;

        bit [7:0] mem_a [0:7][0:7];
        bit [7:0] mem_b [0:7][0:7];
        bit [7:0] mem_c [0:7][0:7];

        function void calculate_expected();
            foreach (mem_c[i,j]) begin
                mem_c[i][j] = 0;

                for (int k = 0; k < 8; k++) begin
                    mem_c[i][j] += mem_a[i][k] * mem_b[k][j];
                end
            end
        endfunction

        function void check_results();
            bit [31:0] expected_word;
            bit [31:0] actual_word;
            bit [7:0] expected_value;
            bit [7:0] actual_value;
            int errors = 0;

            // Check C_TOP: rows 0-3
            for (int i = 0; i < 8; i++) begin
                expected_word = {
                    mem_c[3][i], mem_c[2][i],
                    mem_c[1][i], mem_c[0][i]
                };

                actual_word = env.c_top_agent.drvr.memory.mem[(i + 4) % 8];
                if (actual_word !== expected_word) begin
                    `uvm_error("MATMUL_CHECK",
                        $sformatf("C_TOP mismatch at address %0d: expected=0x%08h actual=0x%08h",
                                i, expected_word, actual_word))
                    errors++;
                end
            end

            // Check C_BOTTOM: rows 4-7
            for (int i = 0; i < 8; i++) begin
                expected_word = {
                    mem_c[7][i], mem_c[6][i],
                    mem_c[5][i], mem_c[4][i]
                };

                actual_word = env.c_bottom_agent.drvr.memory.mem[(i + 4) % 8];
                if (actual_word !== expected_word) begin
                    `uvm_error("MATMUL_CHECK",
                        $sformatf("C_BOTTOM mismatch at address %0d: expected=0x%08h actual=0x%08h",
                                i, expected_word, actual_word))
                    errors++;
                end
            end

            if (errors == 0)
                `uvm_info("MATMUL_CHECK", "All Matrix C results match expected values!", UVM_LOW)
            else
                `uvm_error("MATMUL_CHECK",
                    $sformatf("Matrix multiplication failed with %0d mismatches", errors))
        endfunction

		function new(string name, uvm_component parent);
			super.new(name, parent);
		endfunction: new

        function void build_phase(uvm_phase phase);
            super.build_phase(phase);
            env = matmul_env::type_id::create(.name("env"), .parent(this));

            // Randomize input matrices with small values
            foreach (mem_a[i,j])
                mem_a[i][j] = $urandom_range(0, 7);
            foreach (mem_b[i,j])
                mem_b[i][j] = $urandom_range(0, 7);

            // Calculate expected output
            calculate_expected();
        endfunction: build_phase

        function void end_of_elaboration_phase(uvm_phase phase);
            super.end_of_elaboration_phase(phase);

            // A_TOP: rows 0-3
            for (int i = 0; i < 8; i++) begin
                env.a_top_agent.drvr.memory.write_word(
                    {mem_a[3][i], mem_a[2][i],
                    mem_a[1][i], mem_a[0][i]}, i
                );
            end

            // A_BOTTOM: rows 4-7
            for (int i = 0; i < 8; i++) begin
                env.a_bottom_agent.drvr.memory.write_word(
                    {mem_a[7][i], mem_a[6][i],
                    mem_a[5][i], mem_a[4][i]}, i
                );
            end

            // B_LEFT: columns 0-3
            for (int i = 0; i < 8; i++) begin
                env.b_left_agent.drvr.memory.write_word(
                    {mem_b[i][3], mem_b[i][2],
                    mem_b[i][1], mem_b[i][0]}, i
                );
            end

            // B_RIGHT: columns 4-7
            for (int i = 0; i < 8; i++) begin
                env.b_right_agent.drvr.memory.write_word(
                    {mem_b[i][7], mem_b[i][6],
                    mem_b[i][5], mem_b[i][4]}, i
                );
            end
	    `uvm_info("MEM_INIT", $sformatf(
	    "A_TOP[6]=%08h A_BOTTOM[2]=%08h B_LEFT[6]=%08h B_RIGHT[2]=%08h",
	    env.a_top_agent.drvr.memory.mem[6],
	    env.a_bottom_agent.drvr.memory.mem[2],
	    env.b_left_agent.drvr.memory.mem[6],
	    env.b_right_agent.drvr.memory.mem[2]), UVM_LOW)
        endfunction

		task run_phase(uvm_phase phase);
            apb_matmul_cfg_seq apb_cfg_seq;
            apb_matmul_poll_seq apb_poll_seq;
            matmul_sequence a_top_agent_seq;
            matmul_sequence a_bottom_agent_seq;
            matmul_sequence b_left_agent_seq;
            matmul_sequence b_right_agent_seq;
            matmul_sequence c_top_agent_seq;
            matmul_sequence c_bottom_agent_seq;
            super.run_phase(phase);
			phase.raise_objection(.obj(this));
				apb_cfg_seq = apb_matmul_cfg_seq::type_id::create(.name("apb_cfg_seq"), .contxt(get_full_name()));
                a_top_agent_seq = matmul_sequence::type_id::create(.name("a_top_agent_seq"), .contxt(get_full_name()));
                a_bottom_agent_seq = matmul_sequence::type_id::create(.name("a_bottom_agent_seq"), .contxt(get_full_name()));
                b_left_agent_seq = matmul_sequence::type_id::create(.name("b_left_agent_seq"), .contxt(get_full_name()));
                b_right_agent_seq = matmul_sequence::type_id::create(.name("b_right_agent_seq"), .contxt(get_full_name()));
                c_top_agent_seq = matmul_sequence::type_id::create(.name("c_top_agent_seq"), .contxt(get_full_name()));
                c_bottom_agent_seq = matmul_sequence::type_id::create(.name("c_bottom_agent_seq"), .contxt(get_full_name()));
                apb_poll_seq = apb_matmul_poll_seq::type_id::create(.name("apb_poll_seq"), .contxt(get_full_name()));

                apb_cfg_seq.start(env.master_agent.m_sequencer);
	    `uvm_info("MEM_INIT", $sformatf(
	    "A_TOP[6]=%08h A_BOTTOM[2]=%08h B_LEFT[6]=%08h B_RIGHT[2]=%08h",
	    env.a_top_agent.drvr.memory.mem[6],
	    env.a_bottom_agent.drvr.memory.mem[2],
	    env.b_left_agent.drvr.memory.mem[6],
	    env.b_right_agent.drvr.memory.mem[2]), UVM_LOW)
                fork
                    a_top_agent_seq.start(env.a_top_agent.seqr);
                    a_bottom_agent_seq.start(env.a_bottom_agent.seqr);
                    b_left_agent_seq.start(env.b_left_agent.seqr);
                    b_right_agent_seq.start(env.b_right_agent.seqr);
                    c_top_agent_seq.start(env.c_top_agent.seqr);
                    c_bottom_agent_seq.start(env.c_bottom_agent.seqr);
                join_none
                apb_poll_seq.start(env.master_agent.m_sequencer);
                check_results();
			phase.drop_objection(.obj(this));
		endtask: run_phase
endclass
