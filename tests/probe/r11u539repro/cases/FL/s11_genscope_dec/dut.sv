// the decimal literal value in a generate block's cont_assign
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    f = 8'd9;
  endfunction
  if (1) begin : g
    assign y = f(4'd0);
  end
endmodule
