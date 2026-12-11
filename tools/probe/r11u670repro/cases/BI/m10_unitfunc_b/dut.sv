package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
function automatic int g();
  import p::*;
  return f();
endfunction
module top(output int o);
  assign o = g();
endmodule
