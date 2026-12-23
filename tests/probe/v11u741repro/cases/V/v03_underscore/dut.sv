class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) a_t;
typedef B#(4) _b;
module top;
  a_t u;
  _b v;
endmodule
