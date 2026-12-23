module dut(input logic [7:0] x, output logic [7:0] id);
  function [7:0] f;
    input [3:0] k;
    input signed [7:0] a;
    f = a + k;
  endfunction
  always_comb id = f(4'd1, x);
endmodule
