class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) a;
typedef B#(4) Z;
module top;
  a u;
  Z v;
endmodule
