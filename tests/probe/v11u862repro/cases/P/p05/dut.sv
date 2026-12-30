module m #(parameter W = 4) (input [W-1:0] a, output [W-1:0] y);
  wire [W-1:0] a;
  assign y = a;
endmodule
module top(input [3:0] i, output [3:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    m #(k + 2) u(.a(i), .y(o[k]));
  end
endmodule
