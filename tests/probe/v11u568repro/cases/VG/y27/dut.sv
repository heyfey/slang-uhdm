module dut #(parameter logic [7:0] K = 8'hA5) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & K[i*4 +: 4];
  end
endmodule
