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
module top (input int unsigned a, output int unsigned o);
  function automatic int unsigned pf2(input int unsigned n);
    return pf(n) + 1;
  endfunction
  assign o = pf2(a);
endmodule
