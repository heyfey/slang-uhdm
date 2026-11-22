// v11u506 VI/i04_class_param_method: attack grid of pass 506 (class parameter in method).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  class C #(parameter int W = 8);
    function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  initial begin
    p::C #(4) c;
    c = new;
    o = c.f(a);
  end
endmodule
