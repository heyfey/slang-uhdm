package pk;
  parameter int unsigned PQ = 16;
  function automatic int unsigned pf(input int unsigned n);
    return n + 1;
  endfunction
  function automatic int unsigned pg(input int unsigned n);
    return n + 2;
  endfunction
  task automatic pt(input int unsigned n, output int unsigned m);
    m = n + 3;
  endtask
endpackage
import pk::pf;
module sub (input int unsigned a, output int unsigned o);
  assign o = pf(a);
endmodule
module top (input int unsigned a, output int unsigned o [2]);
  sub s0 (.a(a), .o(o[0]));
  sub s1 (.a(a + 1), .o(o[1]));
endmodule
