// pass 784 verifier grid DV: control of v26 without the `$display` statement
module top(output wire [7:0] out);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1) begin acc = i + a; end
      f = acc;
    end
  endfunction
  if (1) begin : g
    assign out = f(2'd1);
  end
endmodule
