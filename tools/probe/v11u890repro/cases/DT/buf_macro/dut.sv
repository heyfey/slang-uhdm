`define DL 3
module top(input a, output b);
  buf #`DL g (b, a);
endmodule
