package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
package q;
  function automatic int g();
    import p::*;
    return f();
  endfunction
endpackage
module top(output int o);
  assign o = q::g();
endmodule
