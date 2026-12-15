class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
module top;
  typedef B#(32) X;
  typedef B#(64) Y;
  X a;
  Y b;
endmodule
