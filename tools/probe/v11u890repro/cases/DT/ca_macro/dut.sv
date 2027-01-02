`define DL 3
module top(input a, output b);
  assign #`DL b = a;
endmodule
