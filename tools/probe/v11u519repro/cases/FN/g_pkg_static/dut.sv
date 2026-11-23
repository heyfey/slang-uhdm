package p;
  function [3:0] f;
    input [3:0] x;
    integer i;
    begin
      f = 4'b0000;
      for (i = 0; i < 4; i = i + 1)
        f[i] = x[3 - i];
    end
  endfunction
endpackage
module dut(input logic [3:0] a, output logic [3:0] y);
  localparam [3:0] P = p::f(4'b0011);
  assign y = p::f(a) | P;
endmodule
