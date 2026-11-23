module dut(input logic [7:0] a, input logic [7:0] b, output logic [7:0] y);
  logic [7:0] m [2];
  assign m[0] = a;
  assign m[1] = b;
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = f(1) ^ m[0];
endmodule
