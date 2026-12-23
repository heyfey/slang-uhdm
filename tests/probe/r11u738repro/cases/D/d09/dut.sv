module leaf (input logic a, output logic o);
  assign o = a;
endmodule
module dut (input logic [31:0] x, output logic [3:0] o);
  localparam int Cnt = 3;
  for (genvar i = 0; i < 4; i++) begin : g
    leaf l (.a(x[Cnt]), .o(o[i]));
  end
endmodule
