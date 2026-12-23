module dut (input logic [31:0] x, output logic [3:0] o);
  localparam int unsigned BASE = 3;
  for (genvar i = 0; i < 4; i++) begin : g
    localparam int Cnt = i + BASE;
    assign o[i] = x[Cnt];
  end
endmodule
