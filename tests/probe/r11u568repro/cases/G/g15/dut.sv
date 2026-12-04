module dut #(parameter int K = 32'h0000000F) (input logic [31:0] m [2], output logic [31:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & K;
  end
endmodule
