// do while
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    integer i; integer j; reg [7:0] acc;
    begin
      i = 0;
      do begin acc = i + a; i = i + 1; end while (i < 3);
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
