// v11u506 VN/n01_comp_func: attack grid of pass 506 (computed param, bare cast only in a module function).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  assign o = f(a);
endmodule
