module leaf (input logic [31:0] v, output logic o);
  assign o = v[0];
endmodule
module dut (input logic [31:0] x, output logic [3:0] o);
  localparam int unsigned BASE = 3;
  for (genvar i = 0; i < 4; i++) begin : g
    localparam int Cnt = i + BASE;
    leaf l (.v({x[Cnt], 31'd0}), .o(o[i]));
  end
endmodule
