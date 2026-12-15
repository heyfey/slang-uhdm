class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
module m;
  X a;
  Y b;
endmodule
module top;
  m u1();
  m u2();
endmodule
