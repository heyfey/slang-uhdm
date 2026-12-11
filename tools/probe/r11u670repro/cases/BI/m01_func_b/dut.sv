package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top(output int o);
  function automatic int g();
    import p::*;
    return f();
  endfunction
  assign o = g();
endmodule
