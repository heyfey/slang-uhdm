interface ifc #(parameter P = 1);
  logic [15:0] w;
  assign w = P;
endinterface
module top (output logic [15:0] o);
  ifc #(.P(6'h3)) i();
  assign o = i.w;
endmodule
