// the loop body writes nothing but a local the result never reads
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    integer k, c;
    begin
      f = 8'd9;
      c = 0;
      for (k = 0; k < 3; k = k + 1) c = c + 1;
    end
  endfunction
  assign y = f(4'd0);
endmodule
