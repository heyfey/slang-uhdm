// v11u506 VS/s12_xz: attack grid of pass 506 (s12_xz).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 4) (output logic [15:0] o);
  assign o = W'(8'bxx11_zz01);
endmodule
