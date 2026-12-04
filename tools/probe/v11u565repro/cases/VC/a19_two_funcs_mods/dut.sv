// two $unit functions, each called from two modules
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
function automatic logic [5:0] g(logic [5:0] a);
  return a ^ 6'h15;
endfunction
module mb(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::g(a) ^ $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  mb u(.a(a), .z(z));
  assign y = $unit::f($unit::g(a));
endmodule
