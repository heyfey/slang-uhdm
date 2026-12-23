// a module with a $unit:: call instantiated twice, plus a top call
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module c(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y, output logic [5:0] x);
  c u1(.a(a), .z(z));
  c u2(.a(~a), .z(y));
  assign x = $unit::f(a ^ 6'h3);
endmodule
