class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(2) X9;
typedef B#(4) X10;
module top;
  X9 u;
  X10 v;
endmodule
