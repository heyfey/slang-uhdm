interface ifc #(parameter int P = 2);
  logic [3:0][7:0] w;
  assign w = '{P, P + 1, 8'd2, 8'd3};
endinterface
module dut (output logic [7:0] o);
  ifc #(.P(4)) i0 ();
  assign o = i0.w[2];
endmodule
