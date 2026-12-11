package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
package q;
  import p::*;
  function automatic int g();
    return f();
  endfunction
endpackage
module top(output int o);
  assign o = q::g();
endmodule
