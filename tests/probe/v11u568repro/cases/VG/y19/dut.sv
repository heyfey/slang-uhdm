module dut #(parameter logic [3:0] K = 4'hA, parameter logic [3:0] L = 4'h3) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = (m[i] & K) | L;
  end
endmodule
