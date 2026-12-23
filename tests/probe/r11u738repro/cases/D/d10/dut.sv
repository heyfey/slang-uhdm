module leaf (input logic a, output logic o);
  assign o = a;
endmodule
module dut (input logic [31:0] x, output logic o);
  localparam int Cnt = 3;
  leaf l (.a(x[Cnt]), .o(o));
endmodule
