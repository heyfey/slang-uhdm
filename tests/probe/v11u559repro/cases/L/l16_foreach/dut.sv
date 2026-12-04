// foreach over a local array
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    reg [7:0] acc; reg [1:0] arr[3];
    begin
      foreach (arr[k]) acc = k + a;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
