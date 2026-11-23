module dut(input logic [7:0] a, input logic [7:0] b, output logic [7:0] y);
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = {7'b0, (f(1) != 0) && a[0]};
endmodule
