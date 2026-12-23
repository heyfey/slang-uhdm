module dut(input logic [7:0] x, z, output logic [7:0] id);
  function [7:0] f;
    input signed [7:0] a, b;
    f = a + b;
  endfunction
  always_comb id = f(x, z);
endmodule
