module top(input a, output [3:0] z);
  bit b;
  assign b = a;
  assign z = {4{b}};
endmodule
