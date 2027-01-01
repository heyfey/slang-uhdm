interface ifc #(parameter P = 1) ();
  logic v;
  if (P == 1) begin end
endinterface
module top (input logic a, output logic b);
  ifc i ();
  assign b = a;
endmodule
