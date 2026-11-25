// the same function folded in a localparam initializer and in a cont_assign
module dut (output [15:0] y, output [15:0] z);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0;
      for (k = 0; k < 4; k = k + 1) f = f + 16'd3;
    end
  endfunction
  localparam [15:0] P = f(4'd1);
  assign y = P;
  assign z = f(4'd1);
endmodule
