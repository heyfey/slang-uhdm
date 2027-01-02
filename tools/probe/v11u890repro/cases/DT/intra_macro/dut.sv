`define DL 3
module top(input a, output b);
  reg r;
  initial r = #`DL a;
endmodule
