// A static local assigned in a loop that runs, then read (no arrays).
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i;
    reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1)
        acc = i + a;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
