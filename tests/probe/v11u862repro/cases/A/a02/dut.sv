module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  assign y = a;
endmodule
module top(input [3:0] i, output [3:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    m u(.a(i), .y(o[k]));
  end
endmodule
