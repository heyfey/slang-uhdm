// § evalStmtSkipsDisplay784 verifier grid DV: a continuous assignment calls a module function whose while-loop body holds `$display`
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      i = 0; acc = 0;
      while (i < 3) begin acc = acc + a; $display("x"); i = i + 1; end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
