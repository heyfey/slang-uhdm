// nested loops
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    integer i; integer j; reg [7:0] acc;
    begin
      for (i = 0; i < 2; i = i + 1) for (j = 0; j < 2; j = j + 1) acc = i + j + a;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
