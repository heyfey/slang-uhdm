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
module top #(parameter int P = 1) (input logic [31:0] r, output logic [31:0] o);
  if (P == 1) begin : a
    assign o = r;
  end else begin : b
    assign o = ~r;
  end
endmodule
