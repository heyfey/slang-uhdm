package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  function automatic int unsigned jw(input int unsigned n);
    return n + 1;
  endfunction
  parameter int K = 3;
endpackage
module top (input logic [31:0] r, output logic [31:0] o);
  import mp::iw;
  for (genvar t = 0; t < 1; t++) begin : g
    assign o = iw(r);
  end
endmodule
