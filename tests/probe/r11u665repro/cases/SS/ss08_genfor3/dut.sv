module dut (input logic [23:0] a, output logic [23:0] o [3]);
  localparam int W = 6;
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = {<<W{a}};
  end
endmodule
