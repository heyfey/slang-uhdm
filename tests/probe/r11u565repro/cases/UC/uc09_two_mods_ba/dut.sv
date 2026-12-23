// $unit:: calls from two modules, the earlier-declared module named first alphabetically
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module aa(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module zz(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(~a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  zz u1(.a(a), .z(z));
  aa u2(.a(a), .z(y));
endmodule
