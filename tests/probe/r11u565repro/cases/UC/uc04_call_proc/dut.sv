// a $unit:: function call in always_comb
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  always_comb z = $unit::f(a);
endmodule
