package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  function automatic int unsigned jw(input int unsigned n);
    return n + 1;
  endfunction
endpackage
import mp::iw;
module top (input logic [31:0] r, output logic [31:0] o);
  assign o = r;
  function automatic logic [31:0] mf(input logic [31:0] a); return a; endfunction
endmodule
