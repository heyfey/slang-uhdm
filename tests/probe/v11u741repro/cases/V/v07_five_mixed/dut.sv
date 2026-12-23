class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) Q;
typedef logic [3:0] E;
typedef B#(4) D;
typedef B#(6) M;
typedef struct packed { logic a; } C;
typedef B#(8) K;
typedef B L;
module top;
  Q u;
  D v;
  M w;
  K y;
  L z;
endmodule
