module top #(parameter int unsigned DW = 64) (input logic [31:0] r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  for (genvar t = 0; t < 1; t++) begin : g
    always_comb o = r[(DW > 8 ? iw(SW) : 2)-1:0];
  end
endmodule
