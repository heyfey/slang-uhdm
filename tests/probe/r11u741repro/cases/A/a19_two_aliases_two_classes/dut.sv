class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
class D #(parameter p = 1);
  bit [p-1:0] y;
endclass
typedef B#(32) X;
typedef D#(32) U;
typedef B#(64) Y;
typedef D#(64) V;
