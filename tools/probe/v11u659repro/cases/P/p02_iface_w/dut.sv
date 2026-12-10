interface ifc;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
  logic [7:0] s;
endinterface
module top (input logic [7:0] a, output logic y);
  ifc i ();
  assign i.s = a;
  assign y = i.s == i.U;
endmodule
