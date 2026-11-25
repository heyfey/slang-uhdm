module dut(input logic signed [7:0] a, output logic signed [15:0] y0);
  if (1) begin : g
    localparam signed K = -3;
    assign y0 = a + K;
  end
endmodule
