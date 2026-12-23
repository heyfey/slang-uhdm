class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
class D extends B#(4);
  int y;
endclass
typedef D Y;
typedef B#(4) X;
typedef D A;
typedef B Z;
module top;
  Y u;
  X v;
  A w;
  Z z;
endmodule
