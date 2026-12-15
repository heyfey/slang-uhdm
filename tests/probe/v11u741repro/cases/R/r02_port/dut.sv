class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
module sub(input Y i);
endmodule
module top;
  Y v;
  sub s(.i(v));
endmodule
