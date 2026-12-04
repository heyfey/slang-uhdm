// a $unit:: call in a port connection of an interface instance
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
interface ifc(input logic [5:0] a);
  logic [5:0] q;
  assign q = a;
endinterface
module dut(input logic [5:0] a, output logic [5:0] z);
  ifc i(.a($unit::f(a)));
  assign z = i.q;
endmodule
