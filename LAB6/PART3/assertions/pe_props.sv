// PE-level assertions. Bound to every processing_element instance.
module pe_props(
  input logic clk, input logic reset,
  input logic [7:0] in_a, in_b, out_a, out_b, out_c,
  input logic [4:0] flag);

  // Prop 1: A is passed through the PE with exactly 1 cycle of delay
  a_pass: assert property (@(posedge clk) !reset |=> out_a == $past(in_a))
    else $error("PE %m: out_a != in_a delayed 1 cycle");

  // Prop 2: same for B
  b_pass: assert property (@(posedge clk) !reset |=> out_b == $past(in_b))
    else $error("PE %m: out_b != in_b delayed 1 cycle");

  // Prop 3: reset clears the pass-through registers
  rst_ab: assert property (@(posedge clk) reset |=> (out_a == 8'h0 && out_b == 8'h0))
    else $error("PE %m: out_a/out_b not 0 after reset");

  // Prop 4: reset clears the accumulator and the exception flags
  rst_c: assert property (@(posedge clk) reset |=> (out_c == 8'h0 && flag == 5'h0))
    else $error("PE %m: out_c/flag not 0 after reset");
endmodule
bind processing_element pe_props u_pe_props(.*);