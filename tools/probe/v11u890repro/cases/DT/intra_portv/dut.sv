module top(input a, input [3:0] d, output b);
  reg r;
  initial r = #d a;
endmodule
