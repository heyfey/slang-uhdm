`define PD (* k = "v" *) input a;
module top(a, y);
  `PD
  wire a;
  output y;
  assign y = a;
endmodule
