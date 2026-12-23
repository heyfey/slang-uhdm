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
  function automatic logic [31:0] mf(input logic [31:0] a); return a; endfunction
  assign o = mf(r);
endmodule
