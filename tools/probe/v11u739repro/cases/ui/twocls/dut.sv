package p;
  parameter int A = 5;
endpackage
import p::*;
class k1;
  int x;
  function void f();
    x = A;
  endfunction
endclass
class k2;
  int x;
  function void f();
    x = A;
  endfunction
endclass
module top;
endmodule
