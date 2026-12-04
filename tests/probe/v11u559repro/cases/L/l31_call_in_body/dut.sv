// void call in body
module top(output wire [7:0] out);
  function automatic integer g(input integer x); return x; endfunction
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1) begin acc = i + a; void'(g(i)); end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
