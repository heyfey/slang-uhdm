parameter ZU = 6;
parameter int ZI = 5;
localparam int ZL = 4;
interface ifc;
  logic [ZI:0] iv;
endinterface
module top(input logic [ZU+1:0] a, output logic [(ZI):0] b, output logic [ZU-ZL:0] c);
  logic [ZL:ZI-ZL] v;
  ifc i();
  assign b = a[ZI:0];
  assign c = a[ZU-ZL:0];
  assign v = a[ZL:1];
endmodule
