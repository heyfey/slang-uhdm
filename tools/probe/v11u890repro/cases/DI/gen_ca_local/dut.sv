module top(input a, output b);
  if (1) begin : g
    reg [3:0] rg;
    assign #rg b = a;
  end
endmodule
