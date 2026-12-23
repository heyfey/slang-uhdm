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
module top #(parameter int P = 1) (input int unsigned a, output int unsigned o);
  if (P > 0) begin : gi
    for (genvar t = 0; t < 2; t++) begin : gf
      int unsigned q;
      assign q = pf(a);
    end
  end
  assign o = gi.gf[1].q;
endmodule
