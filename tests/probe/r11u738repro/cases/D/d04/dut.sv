module leaf (input logic a, output logic o);
  assign o = a;
endmodule
module dut (input logic [31:0] x, input logic [31:0] y, output logic [3:0] o);
  localparam int unsigned BASE = 3;
  for (genvar i = 0; i < 4; i++) begin : g
    localparam int Cnt = i + BASE;
    leaf l (.a(x[i + BASE] & ~y[i + BASE]), .o(o[i]));
  end
endmodule
