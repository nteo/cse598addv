// All the bindings for top_props and pe_props are stored here

// Top-level assertions (top_props.sv); port names match apb_top signals
bind apb_top top_props u_top_props(.*, .c_data_available(u_matmul.u_matmul_8x8.c_data_available));

// PE-level assertions (pe_props.sv)
// One bind per PE, 4 blocks x 16 PEs = 64 (I want to cry...)
// Instance name u_pe_<matrix_block>_<pe_block>, e.g. testbench.u_top.u_pe_00_pe00.

// matmul_4x4_systolic_00
bind apb_top pe_props u_pe_00_pe00 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.flag)
);
bind apb_top pe_props u_pe_00_pe01 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe01.flag)
);
bind apb_top pe_props u_pe_00_pe02 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe02.flag)
);
bind apb_top pe_props u_pe_00_pe03 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe03.flag)
);
bind apb_top pe_props u_pe_00_pe10 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe10.flag)
);
bind apb_top pe_props u_pe_00_pe11 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe11.flag)
);
bind apb_top pe_props u_pe_00_pe12 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe12.flag)
);
bind apb_top pe_props u_pe_00_pe13 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe13.flag)
);
bind apb_top pe_props u_pe_00_pe20 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe20.flag)
);
bind apb_top pe_props u_pe_00_pe21 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe21.flag)
);
bind apb_top pe_props u_pe_00_pe22 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe22.flag)
);
bind apb_top pe_props u_pe_00_pe23 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe23.flag)
);
bind apb_top pe_props u_pe_00_pe30 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe30.flag)
);
bind apb_top pe_props u_pe_00_pe31 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe31.flag)
);
bind apb_top pe_props u_pe_00_pe32 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe32.flag)
);
bind apb_top pe_props u_pe_00_pe33 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe33.flag)
);

// matmul_4x4_systolic_01
bind apb_top pe_props u_pe_01_pe00 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe00.flag)
);
bind apb_top pe_props u_pe_01_pe01 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe01.flag)
);
bind apb_top pe_props u_pe_01_pe02 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe02.flag)
);
bind apb_top pe_props u_pe_01_pe03 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe03.flag)
);
bind apb_top pe_props u_pe_01_pe10 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe10.flag)
);
bind apb_top pe_props u_pe_01_pe11 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe11.flag)
);
bind apb_top pe_props u_pe_01_pe12 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe12.flag)
);
bind apb_top pe_props u_pe_01_pe13 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe13.flag)
);
bind apb_top pe_props u_pe_01_pe20 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe20.flag)
);
bind apb_top pe_props u_pe_01_pe21 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe21.flag)
);
bind apb_top pe_props u_pe_01_pe22 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe22.flag)
);
bind apb_top pe_props u_pe_01_pe23 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe23.flag)
);
bind apb_top pe_props u_pe_01_pe30 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe30.flag)
);
bind apb_top pe_props u_pe_01_pe31 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe31.flag)
);
bind apb_top pe_props u_pe_01_pe32 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe32.flag)
);
bind apb_top pe_props u_pe_01_pe33 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_01.u_systolic_pe_matrix.pe33.flag)
);

// matmul_4x4_systolic_10
bind apb_top pe_props u_pe_10_pe00 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe00.flag)
);
bind apb_top pe_props u_pe_10_pe01 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe01.flag)
);
bind apb_top pe_props u_pe_10_pe02 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe02.flag)
);
bind apb_top pe_props u_pe_10_pe03 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe03.flag)
);
bind apb_top pe_props u_pe_10_pe10 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe10.flag)
);
bind apb_top pe_props u_pe_10_pe11 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe11.flag)
);
bind apb_top pe_props u_pe_10_pe12 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe12.flag)
);
bind apb_top pe_props u_pe_10_pe13 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe13.flag)
);
bind apb_top pe_props u_pe_10_pe20 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe20.flag)
);
bind apb_top pe_props u_pe_10_pe21 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe21.flag)
);
bind apb_top pe_props u_pe_10_pe22 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe22.flag)
);
bind apb_top pe_props u_pe_10_pe23 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe23.flag)
);
bind apb_top pe_props u_pe_10_pe30 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe30.flag)
);
bind apb_top pe_props u_pe_10_pe31 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe31.flag)
);
bind apb_top pe_props u_pe_10_pe32 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe32.flag)
);
bind apb_top pe_props u_pe_10_pe33 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_10.u_systolic_pe_matrix.pe33.flag)
);

// matmul_4x4_systolic_11
bind apb_top pe_props u_pe_11_pe00 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe00.flag)
);
bind apb_top pe_props u_pe_11_pe01 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe01.flag)
);
bind apb_top pe_props u_pe_11_pe02 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe02.flag)
);
bind apb_top pe_props u_pe_11_pe03 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe03.flag)
);
bind apb_top pe_props u_pe_11_pe10 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe10.flag)
);
bind apb_top pe_props u_pe_11_pe11 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe11.flag)
);
bind apb_top pe_props u_pe_11_pe12 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe12.flag)
);
bind apb_top pe_props u_pe_11_pe13 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe13.flag)
);
bind apb_top pe_props u_pe_11_pe20 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe20.flag)
);
bind apb_top pe_props u_pe_11_pe21 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe21.flag)
);
bind apb_top pe_props u_pe_11_pe22 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe22.flag)
);
bind apb_top pe_props u_pe_11_pe23 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe23.flag)
);
bind apb_top pe_props u_pe_11_pe30 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe30.flag)
);
bind apb_top pe_props u_pe_11_pe31 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe31.flag)
);
bind apb_top pe_props u_pe_11_pe32 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe32.flag)
);
bind apb_top pe_props u_pe_11_pe33 (
  .clk   (clk),
  .reset (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.reset),
  .in_a  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.in_a),
  .in_b  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.in_b),
  .out_a (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.out_a),
  .out_b (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.out_b),
  .out_c (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.out_c),
  .flag  (u_matmul.u_matmul_8x8.matmul_4x4_systolic_11.u_systolic_pe_matrix.pe33.flag)
);