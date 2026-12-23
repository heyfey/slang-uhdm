module dut #(parameter bit [3:0] K = 4'b0101) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] ^ K;
  end
endmodule
