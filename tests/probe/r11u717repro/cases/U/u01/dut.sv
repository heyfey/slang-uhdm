package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  parameter int K = 3;
endpackage
import mp::iw;
module top (input logic [31:0] r, output logic [31:0] o);
  assign o = iw(r);
endmodule
