`define DL 3
module top(input a, output b);
  reg r;
  initial begin #`DL r = a; end
endmodule
