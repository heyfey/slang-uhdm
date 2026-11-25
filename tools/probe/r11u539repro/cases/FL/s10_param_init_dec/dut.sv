// the decimal literal value folded in a localparam and a cont_assign
module dut (output [7:0] y, output [7:0] z);
  function [7:0] f(input [3:0] n);
    f = 8'd9;
  endfunction
  localparam [7:0] P = f(4'd0);
  assign y = P;
  assign z = f(4'd0);
endmodule
