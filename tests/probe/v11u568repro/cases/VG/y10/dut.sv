module dut #(parameter logic [1:0] K = 2'd1) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = {3'b0, m[i][K]};
  end
endmodule
