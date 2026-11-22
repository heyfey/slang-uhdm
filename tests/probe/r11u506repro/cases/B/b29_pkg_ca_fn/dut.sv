// r11u506 B/b29: size cast by a header-imported package parameter in a module function
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int unsigned W = 8;
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    return W'(x);
  endfunction
  assign o = f(a);
endmodule
