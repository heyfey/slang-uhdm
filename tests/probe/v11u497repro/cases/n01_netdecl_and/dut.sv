module dut(input [3:0] a, input b, output [15:0] y);
  function [15:0] oh(input [3:0] bin);
    begin
      oh = 16'h0000;
      oh[bin] = 1'b1;
    end
  endfunction
  wire [15:0] w = oh(a) & {16{b}};
  assign y = w;
endmodule
