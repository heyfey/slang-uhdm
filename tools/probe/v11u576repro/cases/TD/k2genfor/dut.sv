module dut (input logic [31:0] a, output logic [63:0] o);
  typedef logic [7:0] e_t;
  for (genvar i = 0; i < 2; i++) begin : g
    wire e_t [1:0][1:0] n = a;
    assign o[i*32 +: 32] = n;
  end
endmodule
