class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(4) A;
typedef A W;
typedef W X;
module top;
  A u;
  W v;
  X w;
endmodule
