package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
class C;
  int x;
  function int f(); return x + K; endfunction
endclass
module top; C c; endmodule
