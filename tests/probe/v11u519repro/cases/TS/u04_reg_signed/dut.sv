module dut(input logic [7:0] x, output logic [7:0] id);
  function [7:0] f;
    input reg signed [7:0] a;
    f = a;
  endfunction
  always_comb id = f(x);
endmodule
