package p;
  parameter int A = 5;
endpackage
package q;
  import p::A;
  export p::A;
endpackage
import q::*;
class k1;
  int x;
  function void f();
    x = A;
  endfunction
endclass
module top;
endmodule
