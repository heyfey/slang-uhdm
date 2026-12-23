// a $unit:: function called twice
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  assign z = $unit::f(a);
  assign y = $unit::f(~a);
endmodule
