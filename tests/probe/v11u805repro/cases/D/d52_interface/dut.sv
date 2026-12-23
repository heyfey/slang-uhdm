interface ifc #(parameter real G = 3.25);
  localparam int K = int'(G * 4.0);
  logic [31:0] w;
  assign w = K;
endinterface
module dut(output longint a, b);
  ifc i0();
  ifc #(.G(3.4)) i1();
  assign a = i0.w;
  assign b = i1.w;
endmodule
