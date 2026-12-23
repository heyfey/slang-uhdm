module dut(output wire [1:0] out);
  function [1:0] f(input [1:0] a);
    logic [3:0][3:0] m;
    m[1][2] = 1'b1;
    f = a ^ m[1][1:0];
  endfunction
  assign out = f(2'd3);
endmodule
