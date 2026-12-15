class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) a0;
typedef B#(4) a$;
module top;
  a0 u;
  a$ v;
endmodule
