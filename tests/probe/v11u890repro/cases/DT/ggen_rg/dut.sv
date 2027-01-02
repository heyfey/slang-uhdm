module top(input a, output b);
  reg [3:0] rg;
  if (1) begin : g
    not #rg n (b, a);
  end
endmodule
