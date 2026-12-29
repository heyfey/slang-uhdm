module top(input clk, input i, output q);
  for (genvar k = 0; k < 3; k = k + 1) begin : g
    (* keep *) reg a;
    always @(posedge clk) a <= i;
  end
  assign q = g[0].a;
endmodule
