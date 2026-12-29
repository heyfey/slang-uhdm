module top(input clk, input i, output q);
  if (1) begin : g
    (* keep *) reg a;
    always @(posedge clk) a <= i;
    assign q = a;
  end
endmodule
