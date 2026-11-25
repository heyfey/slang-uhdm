// control: a while loop whose condition is false on entry
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    integer k;
    begin
      f = 8'd5; k = 0;
      while (k < 0) begin f = f + 8'd1; k = k + 1; end
    end
  endfunction
  assign y = f(4'd0);
endmodule
