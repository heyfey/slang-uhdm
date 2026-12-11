package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module m(output int o);
  int x;
  import p::*;
  initial begin
    x = f();
  end
  assign o = x;
endmodule
module top(output int o1, o2);
  m u1(o1);
  m u2(o2);
endmodule
