module dut #(parameter logic signed [3:0] K = 4'sh5) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] & K;
  end
endmodule
