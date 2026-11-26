module dut(input wire clk, input wire [7:0] d, output wire [7:0] q);
  if (1) begin : g
    reg [7:0] r = 8'h00;
    always @(posedge clk) r <= d;
    if (1) begin : h
      assign q = r;
    end
  end
endmodule
