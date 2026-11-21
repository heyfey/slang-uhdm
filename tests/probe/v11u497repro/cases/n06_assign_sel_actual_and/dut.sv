module dut(input [15:0] ir, input b, output [15:0] y);
  function [15:0] oh(input [3:0] bin);
    begin
      oh = 16'h0000;
      oh[bin] = 1'b1;
    end
  endfunction
  assign y = oh(ir[15:12]) & {16{b}};
endmodule
