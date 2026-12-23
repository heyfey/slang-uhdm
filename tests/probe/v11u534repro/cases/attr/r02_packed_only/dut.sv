module dut(input clk, input [7:0] d, output logic [7:0] q);
  (* keep *) logic [1:0][3:0] p;
  always_ff @(posedge clk) begin p <= d; q <= p; end
endmodule
