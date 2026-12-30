module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  if (1) begin : g
    assign y = a;
  end
endmodule
