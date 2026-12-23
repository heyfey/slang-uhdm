package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
interface ifc;
  wire word_t d;
  modport m(input d);
endinterface
module dut(input logic [7:0] a, output logic [7:0] b);
  ifc i();
  assign i.d = a;
  assign b = i.d;
endmodule
