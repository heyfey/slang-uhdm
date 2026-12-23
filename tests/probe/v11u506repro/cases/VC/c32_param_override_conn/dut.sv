// v11u506 VC/c32_param_override_conn: attack grid of pass 506 (cast in a parameter override).
// The grid and its README: tools/probe/v11u506repro/README.md.
module sub #(parameter logic [15:0] K = 0) (output logic [15:0] y);
  assign y = K;
endmodule
module dut #(parameter int W = 8) (output logic [15:0] o);
  sub #(.K(W'(16'h1ff))) u (.y(o));
endmodule
