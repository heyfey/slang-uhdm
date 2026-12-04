// a $unit::T variable in an interface and a package
typedef logic [3:0] w_t;
interface ifc;
  $unit::w_t s;
endinterface
module dut(input logic [3:0] a, output logic [3:0] z);
  ifc i();
  assign i.s = a;
  assign z = i.s;
endmodule
