`define HI(p) (p*2-1)
interface ifc;
  logic [31:0] a;
endinterface
module dut #(parameter P = 4) (input logic [31:0] x0, output logic [7:0] d0);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x0;
  assign d0 = r[0].a[`HI(P):0];
endmodule
