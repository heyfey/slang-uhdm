// § evalStmtSkipsDisplay784 verifier grid DV: a continuous assignment calls a module function whose loop body is only `$display`
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      acc = a;
      for (i = 0; i < 3; i = i + 1) $display("x");
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
