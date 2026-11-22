// r11u506 B/b31: size cast in a package function, called from an always_comb
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  localparam int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x);
    logic [15:0] y;
    y = W'(x);
    return y;
  endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  always_comb o = p::f(a);
endmodule
