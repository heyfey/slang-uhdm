class Cc; int k; endclass
module m (input logic x, Cc h, output logic y);
  logic w;
  assign y = x;
endmodule
module top;
  logic x, y;
  Cc hh;
  m u(.x(x), .h(hh), .y(y));
endmodule
