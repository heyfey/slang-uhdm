// a $unit:: function call
function automatic logic [5:0] unit_mix(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::unit_mix(a);
endmodule
