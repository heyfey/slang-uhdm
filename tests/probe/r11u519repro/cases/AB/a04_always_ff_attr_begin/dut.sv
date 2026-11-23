module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  always_ff @(posedge clk) (* keep *) begin
    q <= d;
  end
endmodule
