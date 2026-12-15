package p;
  parameter int A = 5;
endpackage
import p::A;
class k1;
  int x;
  function void f();
    x = A;
  endfunction
endclass
module top;
endmodule
