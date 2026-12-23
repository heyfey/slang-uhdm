// control: a while loop writing only a local the result never reads
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    integer k, c;
    begin
      f = 8'd9; c = 0; k = 0;
      while (k < 3) begin c = c + 1; k = k + 1; end
    end
  endfunction
  assign y = f(4'd0);
endmodule
