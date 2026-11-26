module dut(input wire clk, input wire d, output wire q);
  if (1) begin : g
    reg r = 1'b0;
    always @(posedge clk) r <= d;
    assign q = r;
  end
endmodule
