// v11u506 VI/i03_program: attack grid of pass 506 (program cast).
// The grid and its README: tools/probe/v11u506repro/README.md.
program prg #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endprogram
module dut (input logic [15:0] a, output logic [15:0] o);
  prg u (.a(a), .o(o));
endmodule
