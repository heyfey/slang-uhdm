module top #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  function automatic logic [31:0] g(logic [31:0] x); return x[iw(SW)-1:0]; endfunction
  always_comb o = g(r);
endmodule
