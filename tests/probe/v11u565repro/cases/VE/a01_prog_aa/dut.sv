// $unit:: calls from a program named before the module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
program aa(input logic [5:0] a);
  logic [5:0] q;
  initial q = $unit::f(a);
endprogram
module dut(input logic [5:0] a, output logic [5:0] z);
  aa p(.a(a));
  assign z = $unit::f(~a);
endmodule
