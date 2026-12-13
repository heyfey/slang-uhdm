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
module sub (input logic [31:0] r, output logic [31:0] o);
  assign o = r;
endmodule
module top (input logic [31:0] r, output logic [31:0] o);
  sub u0 (.r(r), .o(o));
endmodule
