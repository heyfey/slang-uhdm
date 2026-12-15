package p;
class C #(parameter w = 1);
  bit [w-1:0] x;
endclass
endpackage
import p::*;
typedef C#(8) X;
typedef C#(16) Y;
module top;
  X a;
  Y b;
endmodule
