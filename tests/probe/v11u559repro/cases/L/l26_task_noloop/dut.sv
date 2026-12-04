// system task, no loop (control)
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      acc = a;
      $display("x");
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
