module top(output [39:0] o);
  if (1) begin : g
    wire [39:0] a;
    assign a = "AB";
  end
  assign o = g.a;
endmodule
