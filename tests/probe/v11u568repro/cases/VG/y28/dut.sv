module dut #(parameter logic [3:0] K = 4'hA) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = m[i] == K ? 4'h1 : 4'h0;
  end
endmodule
