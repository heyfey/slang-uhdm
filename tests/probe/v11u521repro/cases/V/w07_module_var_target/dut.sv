module dut(output wire [1:0] out);
  reg [3:0] mv[4];
  function [1:0] f(input [1:0] a);
    mv[1][2] = 1'b1;
    f = a;
  endfunction
  assign out = f(2'd3);
endmodule
