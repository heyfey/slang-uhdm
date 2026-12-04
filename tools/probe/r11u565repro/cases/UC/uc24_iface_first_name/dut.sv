// $unit:: calls from an interface named before the module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
interface ai(input logic [5:0] a);
  logic [5:0] z;
  assign z = $unit::f(a);
endinterface
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  ai i(.a(a));
  assign z = i.z;
  assign y = $unit::f(~a);
endmodule
