// a $unit:: call, then a bare call in a later module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module zz(input logic [5:0] a, output logic [5:0] z);
  assign z = f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  zz u(.a(a), .z(z));
  assign y = $unit::f(~a);
endmodule
