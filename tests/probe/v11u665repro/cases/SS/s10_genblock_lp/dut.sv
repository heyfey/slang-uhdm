module dut (input logic [31:0] a, output logic [31:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam L = 2 << i;
    assign o[i] = {<<L{a}};
  end
endmodule
