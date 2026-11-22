// r11u506 B/b09: size cast in a module function
// The grid and its README: tools/probe/r11u506repro/README.md.
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    return W'(x);
  endfunction
  assign o = f(a);
endmodule
