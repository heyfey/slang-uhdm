package p;
  int a;
  logic [3:0] b;
endpackage
package q;
  import p::*;
  export p::*;
  int c;
endpackage
import q::*;
module top;
  initial begin c = 2; p::a = 3; end
endmodule
