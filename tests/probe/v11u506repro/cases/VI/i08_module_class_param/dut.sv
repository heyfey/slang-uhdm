// v11u506 VI/i08_module_class_param: attack grid of pass 506 (module-local class param).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut (input logic [15:0] a, output logic [15:0] o);
  class C #(parameter int W = 8);
    static function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
  assign o = C#(4)::f(a);
endmodule
