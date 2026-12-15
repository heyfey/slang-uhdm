class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B Y;
typedef B#() X;
typedef B#(1) W;
module top;
  Y u;
  X v;
  W w;
endmodule
