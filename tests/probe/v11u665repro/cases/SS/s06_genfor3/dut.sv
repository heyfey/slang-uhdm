module dut #(parameter W = 8) (input logic [31:0] a, output logic [31:0] o [3]);
  for (genvar i = 1; i < 4; i++) begin : g
    assign o[i-1] = {<<i{a}};
  end
endmodule
