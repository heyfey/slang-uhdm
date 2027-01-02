module top(input a, output b);
  if (1) begin : g
    reg [3:0] rg;
    buf #rg n (b, a);
  end
endmodule
