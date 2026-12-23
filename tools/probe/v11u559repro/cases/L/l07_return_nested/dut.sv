// return hidden in a nested block
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    integer i; integer j; reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1) begin begin if (i == 5) return 8'd0; end acc = i + a; end
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
