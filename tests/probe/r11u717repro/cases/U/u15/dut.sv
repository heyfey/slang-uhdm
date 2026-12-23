package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  function automatic int unsigned jw(input int unsigned n);
    return n + 1;
  endfunction
  parameter int K = 3;
endpackage
import mp::iw;
module top (input logic [31:0] r, output logic [31:0] o);
  for (genvar t = 0; t < 1; t++) begin : g
    function automatic logic [31:0] lf(input logic [31:0] a); return a; endfunction
    assign o = lf(r);
  end
endmodule
