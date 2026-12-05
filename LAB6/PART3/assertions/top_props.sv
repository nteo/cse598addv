// Top-level (matmul_8x8) assertions.
module top_props(
    input logic clk, reset, start_mat_mul, c_data_available, done_mat_mul);

    // Prop 1: c_data_available first rises exactly 27 cycles after start rose
    c_latency: assert property (@(posedge clk) disable iff (reset)
        $rose(c_data_available) |-> $past($rose(start_mat_mul), 27))
        else $error("%m: c_data_available not 27 cycles after start");

    // Prop 2: done rises exactly 18 cycles after start rose
    done_latency: assert property (@(posedge clk) disable iff (reset)
        $rose(done_mat_mul) |-> $past($rose(start_mat_mul), 18))
        else $error("%m: done not 18 cycles after start");

    // Prop 3: dropping start deasserts c_data_available on the next cycle
    start_drop: assert property (@(posedge clk) disable iff (reset)
        $fell(start_mat_mul) |=> !c_data_available)
        else $error("%m: c_data_available stuck after start dropped");

    // Prop 4: reset deasserts c_data_available
    rst_c_avail: assert property (@(posedge clk) reset |=> !c_data_available)
        else $error("%m: c_data_available high after reset");
endmodule
bind matmul_8x8 top_props u_top_props(.*);