// a $unit:: call in a module variable initializer before an assignment in a later-named module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module zz(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z);
  logic [5:0] v = $unit::f(6'h5);
  zz u(.a(a), .z(z));
endmodule
