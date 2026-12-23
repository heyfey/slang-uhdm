module dut(input logic clk, b, output logic z);
  always_ff @(posedge clk) begin
    lbl: z <= b;
  end
endmodule
