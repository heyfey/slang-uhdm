module top #(parameter int unsigned DW = 64) (input logic clk, input logic [31:0] r, output logic [31:0] o);
  function automatic int unsigned iw(input int unsigned n);
    return $clog2(n);
  endfunction
  localparam int unsigned SW = DW / 8;
  always_ff @(posedge clk) o <= r[iw(iw(SW))-1:0];
endmodule
