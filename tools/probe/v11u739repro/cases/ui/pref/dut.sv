package p;
  parameter int A = 5;
  parameter int B = A + 1;
endpackage
import p::*;
class k1;
  int x;
  function void f();
    x = B;
  endfunction
endclass
module top;
endmodule
