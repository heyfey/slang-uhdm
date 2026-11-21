package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
interface ifc;
  logic [3:0] v;
  assign v = p1::X;
endinterface
module dut (output logic [3:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
