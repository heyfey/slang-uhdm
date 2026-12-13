module sub #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  always_comb o = r[iw(SW)-1:0];
endmodule
module top (input logic [31:0] r, output logic [31:0] o, output logic [31:0] p);
  sub #(.DW(32)) u1 (.r(r), .o(o));
  sub u2 (.r(r), .o(p));
endmodule
