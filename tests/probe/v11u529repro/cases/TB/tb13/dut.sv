module sub(input logic [1:0] sel, output logic [3:0] o);
  typedef logic [3:0] m_t [4];
  m_t M;
  assign M[0] = 4'd1;
  assign M[1] = 4'd2;
  assign M[2] = 4'd3;
  assign M[3] = 4'd4;
  assign o = M[sel];
endmodule
module top(input logic [1:0] sel, output logic [3:0] a, output logic [3:0] b);
  sub s1(sel, a);
  sub s2(sel, b);
  generate for (genvar g = 0; g < 1; g++) begin : gg
    logic [3:0] c;
    sub s3(sel, c);
  end endgenerate
endmodule
