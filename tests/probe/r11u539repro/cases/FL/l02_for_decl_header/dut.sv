// loop variable declared in the for header, accumulating into the return variable
module dut (output [63:0] y);
  function [63:0] f(input [31:0] dummy);
    reg [57:0] st [0:1];
    begin
      st[0] = 58'h200_0000_0000_0001;
      st[1] = 58'h100_0000_0000_0000;
      f = 0;
      for (int k = 0; k < 2; k++) f = f ^ st[k];
    end
  endfunction
  assign y = f(0);
endmodule
