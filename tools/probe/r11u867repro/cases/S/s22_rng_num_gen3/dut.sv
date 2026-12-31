module top(input [4:0] i, output [2:0] o);
  for (genvar k = 0; k < 3; k = k + 1) begin : g
    localparam [15:0] p = 16'h6162;
    assign o[k] = p[i];
  end
endmodule
