module sub #(parameter int K = 1) (input logic [7:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2]);
  logic [3:0] m [2];
  assign m = '{a_i[K*4 +: 4], b_i};
  assign o = m;
endmodule
module top(input logic [7:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2], output logic [3:0] p [2]);
  sub #(.K(0)) u0(.a_i, .b_i, .o(o));
  sub #(.K(1)) u1(.a_i, .b_i, .o(p));
endmodule
