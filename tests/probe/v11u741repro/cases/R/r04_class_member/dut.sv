class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
class H;
  Y m;
endclass
module top;
  H h;
endmodule
