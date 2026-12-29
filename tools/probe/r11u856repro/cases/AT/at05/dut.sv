module top(input clk, input i, output q);
generate
  (* keep *) reg [3:0] a;
  always @(posedge clk) a <= {4{i}};
  assign q = a[0];
endgenerate
endmodule
