// v11u506 VN/n02_comp_class: attack grid of pass 506 (computed param, bare cast in a module-local class).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  class C;
    static function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
  assign o = C::f(a);
endmodule
