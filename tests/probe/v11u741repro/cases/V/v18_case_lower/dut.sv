class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) a;
typedef B#(4) z;
module top;
  a u;
  z v;
endmodule
