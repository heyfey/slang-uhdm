`define DL 3
module top(input a, output b);
  wire #`DL w = a;
  assign b = w;
endmodule
