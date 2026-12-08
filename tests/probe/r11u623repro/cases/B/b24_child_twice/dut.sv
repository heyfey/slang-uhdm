module sub #(parameter int N = 2) (input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [N][2]);
  for (genvar g = 0; g < N; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{a_i[g*4 +: 4], b_i};
    assign o[g] = m;
  end
endmodule
module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2], output logic [3:0] p [3][2]);
  sub #(.N(2)) u0(.a_i, .b_i, .o(o));
  sub #(.N(3)) u1(.a_i, .b_i, .o(p));
endmodule
