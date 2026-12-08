module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top(input logic [127:0] a_i, output logic [3:0] o [2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(a_i[q+1 +: 4], o[q]);
  end
endmodule
