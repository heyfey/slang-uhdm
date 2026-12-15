class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) b_t;
typedef B#(64) a_t;
module top;
  b_t u = new;
  a_t v;
endmodule
