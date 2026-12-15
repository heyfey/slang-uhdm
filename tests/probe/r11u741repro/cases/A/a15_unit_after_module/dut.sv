class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
module top;
  typedef B#(32) X;
  X a;
endmodule
typedef B#(64) Y;
