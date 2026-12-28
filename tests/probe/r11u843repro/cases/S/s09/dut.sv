module top(output [31:0] o);
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    wire [31:0] a;
    assign a = "hi";
  end
  assign o = g[0].a;
endmodule
