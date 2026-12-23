module top #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 3; t++) begin : gg
    logic [31:0] q; always_comb q = r[iw(SW)+t-1:0];
  end
  assign o = gg[1].q;
endmodule
