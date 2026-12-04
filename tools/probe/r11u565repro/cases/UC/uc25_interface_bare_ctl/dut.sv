// control of uc15: the bare call inside an interface
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
interface ifc(input logic [5:0] a);
  logic [5:0] z;
  assign z = f(a);
endinterface
module dut(input logic [5:0] a, output logic [5:0] z);
  ifc i(.a(a));
  assign z = i.z;
endmodule
