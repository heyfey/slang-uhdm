`define I(X) sub u(.a(a[X]), .y(y[X]));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [1:0] a, output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    `I(i)
  end
endmodule
