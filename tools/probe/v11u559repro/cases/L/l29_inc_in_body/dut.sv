// ++ in body, acc assigned before
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      acc = 0;
      for (i = 0; i < 3; i = i + 1) acc++;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
