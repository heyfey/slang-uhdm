// r11u506 B/b10: size cast in a package function by the package parameter
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x);
    return W'(x);
  endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = p::f(a);
endmodule
