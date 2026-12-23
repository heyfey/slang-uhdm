module dut(output logic [31:0] y);
  function [31:0] f(input [5:0] x);
    f = 1;
    repeat (x) f = 2 * f;
  endfunction
  localparam P = f(4);
  assign y = P;
endmodule
