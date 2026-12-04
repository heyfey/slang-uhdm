// $unit:: calls from an interface and a module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
interface zi(input logic [5:0] a);
  logic [5:0] z;
  assign z = $unit::f(a);
endinterface
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  zi i(.a(a));
  assign z = i.z;
  assign y = $unit::f(~a);
endmodule
