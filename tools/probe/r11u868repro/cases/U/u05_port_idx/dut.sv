module sub(input a);
endmodule
module top(input [1:-2] v);
  sub s(.a(v[-1]));
endmodule
