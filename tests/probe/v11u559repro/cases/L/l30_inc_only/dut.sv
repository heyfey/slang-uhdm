// ++ then assign
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; integer j; reg [7:0] acc;
    begin
      j = 0;
      for (i = 0; i < 3; i = i + 1) begin j++; acc = j; end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
