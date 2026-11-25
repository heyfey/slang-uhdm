// the call in a generate block's cont_assign
module dut (output [15:0] y);
  function [15:0] f(input [3:0] n);
    integer k;
    begin
      f = 0;
      for (k = 0; k < 4; k = k + 1) f = f + 16'd3;
    end
  endfunction
  if (1) begin : g
    assign y = f(4'd1);
  end
endmodule
