module sub #(parameter int W = 4) (input logic [1:0] sel, output logic [W-1:0] o);
  typedef logic [W-1:0] m_t [4];
  m_t M;
  assign M[0] = W'(1);
  assign M[1] = W'(2);
  assign M[2] = W'(3);
  assign M[3] = {W{1'b1}};
  assign o = M[sel];
endmodule
module top(input logic [1:0] sel, output logic [3:0] a, output logic [7:0] b);
  sub #(.W(4)) s4(sel, a);
  sub #(.W(8)) s8(sel, b);
endmodule
