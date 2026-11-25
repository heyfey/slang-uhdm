module top(output wire [39:0] o1, o2);
  generate if (1) begin : g
    assign o1 = 'b1z;
    wire [39:0] n = 'b01x;
  end endgenerate
  for (genvar i = 0; i < 2; i++) begin : l
    wire [32:0] m = 'b1x;
  end
  assign o2 = 'b10z;
endmodule
