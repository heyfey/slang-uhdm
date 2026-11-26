module dut #(parameter P = 0)(input clk, input [7:0] d, output [7:0] q);
  if (P) begin : t
    assign q = d;
  end else begin : e
    reg [7:0] r;
    always @(posedge clk) r <= d;
    assign q = r;
  end
endmodule
