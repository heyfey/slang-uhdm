module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module mid #(parameter int W = 4) (input logic [127:0] a_i, output logic [3:0] o [2]);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(.x(a_i[q+W +: 4]), .y(o[q]));
  end
endmodule
module top(input logic [127:0] a_i, output logic [3:0] o [2][2]);
  mid #(.W(4)) m0(.a_i(a_i), .o(o[0]));
  mid #(.W(2*4)) m1(.a_i(a_i), .o(o[1]));
endmodule
