`define DL 3
module top(input a, output b);
  and #`DL g (b, a, a);
endmodule
