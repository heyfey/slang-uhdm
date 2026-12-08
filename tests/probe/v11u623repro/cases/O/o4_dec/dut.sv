module sub #(parameter int K = 1) (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[q+K +: 4], b_i};
    assign o[q] = m;
  end
endmodule
module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  sub #(.K(32'd4)) u(.a_i(a_i), .b_i(b_i), .o(o));
endmodule
