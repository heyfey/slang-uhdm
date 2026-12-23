interface ifc;
  localparam W = 8;
  localparam U = 8'(24);
  logic [7:0] s;
endinterface
module top (input logic [7:0] a, output logic y);
  ifc i ();
  assign i.s = a;
  assign y = i.s == i.U;
endmodule
