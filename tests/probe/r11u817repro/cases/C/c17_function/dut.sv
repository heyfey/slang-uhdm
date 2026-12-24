package p;
  function int f(); return 1; endfunction
  parameter int L = 5;
endpackage
import p::f;
class C;
  int x;
endclass
module top; C c; endmodule
