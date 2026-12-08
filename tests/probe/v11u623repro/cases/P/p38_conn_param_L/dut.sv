module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top #(parameter int K = 1)(input logic [127:0] a_i, output logic [3:0] o [2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    localparam int L = q*2;
    sub u(.x(a_i[L+q +: 4]), .y(o[q]));
  end
endmodule
