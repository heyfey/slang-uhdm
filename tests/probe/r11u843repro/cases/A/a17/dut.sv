module top(output [7:0] o);
  wire [3:0] w;
  if (1) begin : g
    assign w = 6'h2e;
  end
  assign o = w;
endmodule
