module dut(input clk, input [1:0] a, input [7:0] d, output logic [7:0] q);
  if (1) begin : g
    (* keep *) logic [7:0] m [0:3];
    always_ff @(posedge clk) begin m[a] <= d; q <= m[a]; end
  end
endmodule
