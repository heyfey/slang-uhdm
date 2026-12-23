module dut (output reg [3:0] y);
  function [3:0] f;
    input [3:0] g;
    reg [3:0] d;
    begin
      d[3:2] = g[1:0];
      d[1:0] = g[3:2];
      f = d;
    end
  endfunction
  assign y = f(4'b0001);
endmodule
