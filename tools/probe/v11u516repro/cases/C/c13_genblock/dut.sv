module dut(input logic [7:0] a, input logic [7:0] b, output logic [7:0] y);
  if (1) begin : g
    wire [7:0] t;
    assign t = f(1) ^ a;
  end
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = 8'd0;
endmodule
