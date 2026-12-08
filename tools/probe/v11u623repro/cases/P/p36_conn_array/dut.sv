module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top(input logic [127:0] a_i, output logic [3:0] o [2][2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u[1:0] (.x(a_i[q+1 +: 8]), .y(o[q]));
  end
endmodule
