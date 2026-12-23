// a $unit:: call from two modules
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module m1(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z);
  m1 u(.a(a), .z(z));
endmodule
