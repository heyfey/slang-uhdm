module sub (input logic [127:0] a_i, input logic [3:0] b_i, output logic [7:0] o);
  for (genvar q = 0; q < 2; q++) begin : gq
    logic [3:0] m [2];
    assign m = '{a_i[q*4+1 +: 4], b_i};
    assign o[q*4 +: 4] = m[0];
  end
endmodule
module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [15:0] o);
  sub u[1:0] (.a_i(a_i), .b_i(b_i), .o(o));
endmodule
