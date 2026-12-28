module top(output [7:0] o);
  wire [3:0] w;
  if (1) begin : g
    assign w = "A";
  end
  assign o = w;
endmodule
