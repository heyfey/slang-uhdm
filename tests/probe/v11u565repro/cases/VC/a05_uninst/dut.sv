// a module with a $unit:: call that is never instantiated (a second top)
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module zz(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] y);
  assign y = $unit::f(~a);
endmodule
