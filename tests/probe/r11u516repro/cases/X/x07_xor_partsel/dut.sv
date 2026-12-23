module dut(input [7:0] a, output [7:0] y);
  localparam [7:0] P = 8'd9;
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = f(1) ^ a[7:0];
endmodule
