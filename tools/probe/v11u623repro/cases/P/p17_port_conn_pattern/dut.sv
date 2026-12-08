module sub (input logic [3:0] x [2], output logic [3:0] y [2]); assign y = x; endmodule
module top (input logic [127:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(.x('{a_i[q*4+1 +: 4], b_i}), .y(o[q]));
  end
endmodule
