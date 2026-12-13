package mp;
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
endpackage
import mp::iw;
module sub #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 3; t++) begin : g
    logic [31:0] q;
    always_comb q = r[iw(SW)-1:0];
  end
  assign o = g[2].q;
endmodule
module top (input logic [31:0] r, output logic [31:0] o0, o1, o2);
  sub #(.DW(64)) u0 (.r(r), .o(o0));
  sub #(.DW(256)) u1 (.r(r), .o(o1));
  sub u2 (.r(r), .o(o2));
endmodule
