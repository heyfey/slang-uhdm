// control: two assignments to the return variable
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    begin
      f = 8'd9;
      f = f + 8'd1;
    end
  endfunction
  assign y = f(4'd0);
endmodule
