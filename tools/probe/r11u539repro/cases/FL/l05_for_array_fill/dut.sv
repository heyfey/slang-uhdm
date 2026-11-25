// the loop fills a local array; straight-line statements combine it
module dut (output [7:0] y);
  function [7:0] f(input [3:0] n);
    reg [7:0] t [0:3];
    integer k;
    begin
      for (k = 0; k < 4; k = k + 1) t[k] = k + 1;
      f = t[1] ^ t[3];
    end
  endfunction
  assign y = f(4'd0);
endmodule
