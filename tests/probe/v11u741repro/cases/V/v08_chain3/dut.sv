class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B X;
typedef X W;
typedef W A;
module top;
  X u;
  W v;
  A w;
endmodule
