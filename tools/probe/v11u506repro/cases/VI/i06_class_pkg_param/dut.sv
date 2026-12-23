// v11u506 VI/i06_class_pkg_param: attack grid of pass 506 (class method reaching package param).
// The grid and its README: tools/probe/v11u506repro/README.md.
package p;
  parameter int W = 8;
  class C;
    function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  initial begin
    p::C c;
    c = new;
    o = c.f(a);
  end
endmodule
