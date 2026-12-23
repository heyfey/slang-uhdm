// $unit:: calls in a final block after an always block
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  final $display("%d", $unit::f(a));
  always_comb z = $unit::f(~a);
endmodule
