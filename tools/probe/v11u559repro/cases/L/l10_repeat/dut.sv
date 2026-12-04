// repeat
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    integer i; integer j; reg [7:0] acc;
    begin
      repeat (3) acc = a;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
