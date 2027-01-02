`define DL 3
module top(input a, output b);
  bufif1 #`DL g (b, a, a);
endmodule
