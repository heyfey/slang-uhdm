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
module sub (input int unsigned a, output int unsigned o);
  assign o = a;
endmodule
import pk::pf;
module top (input int unsigned a, output int unsigned o);
  int unsigned x;
  sub s (.a(a), .o(x));
  assign o = pf(x);
endmodule
