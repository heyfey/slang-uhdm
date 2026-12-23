module dut(input wire clk, input wire [7:0] d, output wire q);
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
    assign q = r[3];
  end
endmodule
