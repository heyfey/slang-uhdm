module dut(input logic clk, b, output logic z);
  always @(posedge clk) begin
    lbl: z <= #1 b;
  end
endmodule
