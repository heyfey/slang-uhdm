// control: no loop, the function assigns a literal and a local
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    integer c;
    begin
      f = 8'd9; c = 0;
    end
  endfunction
  assign y = f(4'd0);
endmodule
