`define SIG(NAME_) logic NAME_;
interface ifc;
  `SIG(p)
  logic z;
endinterface
module dut (input logic a, output logic o);
  ifc i ();
  assign i.p = a; assign i.z = a;
  assign o = i.p | i.z;
endmodule
