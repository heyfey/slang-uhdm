module top #(parameter A = 8'd3);
  if (1) begin : g
    localparam P = A << 4;
  end
endmodule
