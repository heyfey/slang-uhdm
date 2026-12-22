// § evalStmtSkipsDisplay784 verifier grid DV: a continuous assignment calls a module function with `$display` before its loop
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      $display("start");
      for (i = 0; i < 3; i = i + 1) begin acc = i + a; end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
