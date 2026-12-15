class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) Q;
typedef B#(4) D;
typedef B#(6) M;
typedef B#(8) K;
module top;
  Q u;
  D v;
  M w;
  K y;
endmodule
