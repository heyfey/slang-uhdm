module top(input [7:0] in, input inv, output [7:0] out);
  if (1) begin : g
    localparam M = 8;
    and A[M-1:0] (out, in, inv);
  end
endmodule
