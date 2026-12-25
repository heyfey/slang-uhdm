`define AS(X) assign y[X] = a[X];
module top(input logic [1:0] a, output logic [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    `AS(i)
  end
endmodule
