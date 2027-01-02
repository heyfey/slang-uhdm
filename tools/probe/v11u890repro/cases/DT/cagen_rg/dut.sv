module top(input a, output b);
  reg [3:0] rg;
  if (1) begin : g
    assign #rg b = a;
  end
endmodule
