// nested $unit:: calls of two functions
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
function automatic logic [5:0] g(logic [5:0] a);
  return a ^ 6'h15;
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign z = $unit::f($unit::g(a));
  assign y = $unit::g($unit::f(a));
endmodule
