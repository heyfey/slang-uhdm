module dut #(parameter byte K = 8'h0F) (input logic [7:0] m [2], output logic [7:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & K;
  end
endmodule
