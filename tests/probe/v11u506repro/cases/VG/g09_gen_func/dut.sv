// v11u506 VG/g09_gen_func: attack grid of pass 506 (function in module called from generate).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  if (W > 1) begin : g
    assign o = f(a);
  end
endmodule
