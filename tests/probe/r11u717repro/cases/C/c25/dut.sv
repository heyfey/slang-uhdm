package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
endpackage
module top #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  localparam int unsigned SW = DW / 8;
  always_comb o = r[mp::iw(SW)-1:0];
endmodule
