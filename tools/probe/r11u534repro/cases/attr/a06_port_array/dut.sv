module dut(input clk, input [3:0] d, (* keep *) output logic [3:0] q [2]);
  always_ff @(posedge clk) begin q[0] <= d; q[1] <= ~d; end
endmodule
