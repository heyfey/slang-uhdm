// $unit:: calls in a $unit function and in a module
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
function automatic logic [5:0] h(logic [5:0] x);
  return $unit::f(x);
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign z = h(a);
  assign y = $unit::f(~a);
endmodule
