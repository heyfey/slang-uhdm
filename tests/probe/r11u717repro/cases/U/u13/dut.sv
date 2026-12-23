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
  if (1) begin : a
    for (genvar t = 0; t < 2; t++) begin : g
      logic [31:0] q;
      assign q = r;
    end
    assign o = g[1].q;
  end
endmodule
