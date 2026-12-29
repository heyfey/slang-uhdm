module top(input clk, input i, output q);
generate
  begin : g
    (* keep *) reg a;
    always @(posedge clk) a <= i;
    assign q = a;
  end
endgenerate
endmodule
