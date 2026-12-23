class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(4) M;
typedef M A;
typedef B#(2) C;
module top;
  M u;
  A v;
  C w;
endmodule
