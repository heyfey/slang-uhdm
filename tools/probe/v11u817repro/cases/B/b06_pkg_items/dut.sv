package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
package u;
  import p::*;
  import p::K;
  class C;
    int x = K;
  endclass
  function automatic int g(); return K + L; endfunction
endpackage
module top(output int o);
  u::C c;
  assign o = u::g();
endmodule
