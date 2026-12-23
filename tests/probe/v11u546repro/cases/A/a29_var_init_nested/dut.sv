module dut(input clk, input [7:0] d, output [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h1;
    always @(posedge clk) r <= d;
    if (1) begin : h
      logic [7:0] v = r;
      assign q = v;
    end
  end
endmodule
