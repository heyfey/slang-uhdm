typedef struct packed { logic [31:0] addr; logic v; } s_t;
module sub #(parameter int unsigned DW = 64) (input s_t r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 2; t++) begin : g
    logic [31:0] q;
    always_comb q = r.addr[31 -: iw(SW)];
  end
  assign o = g[1].q;
endmodule
module top (input s_t r, output logic [31:0] o0, o1);
  sub #(.DW(64)) u0 (.r(r), .o(o0));
  sub #(.DW(128)) u1 (.r(r), .o(o1));
endmodule
