module sub(input logic [3:0] x, output logic [3:0] y); assign y = x; endmodule
module top(input logic [127:0] a_i, output logic [127:0] o);
  for (genvar q = 0; q < 2; q++) begin : gq
    sub u(.x(a_i[q+1 +: 4]), .y(o[q<<2 +: 4]));
  end
endmodule
