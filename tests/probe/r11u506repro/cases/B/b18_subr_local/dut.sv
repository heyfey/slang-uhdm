// r11u506 B/b18: size cast by a function-local localparam
module dut (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    localparam int VW = 8;
    return VW'(x);
  endfunction
  assign o = f(a);
endmodule
