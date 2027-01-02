module top(input a, output b);
  reg [3:0] rg;
  if (1) begin : g
    reg [2:0] rg;
    buf #rg n (b, a);
  end
endmodule
