interface ifc #(parameter int P = 0);
  logic [7:0] x, o;
  assign o = (P != 0) ? x + 8'd1 : 8'h19;
endinterface
module top (output logic [7:0] o);
  ifc i ();
  assign o = i.o;
endmodule
