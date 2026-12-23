// a $unit function that calls $unit::f declared after f's module caller
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign z = $unit::f(a);
  assign y = h(a);
endmodule
function automatic logic [5:0] h(logic [5:0] x);
  return $unit::f(x);
endfunction
