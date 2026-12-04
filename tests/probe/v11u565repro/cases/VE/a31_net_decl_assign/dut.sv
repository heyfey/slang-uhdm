// a $unit:: call in a net declaration assignment after a continuous assignment
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module zz(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  zz u(.a(a), .z(z));
  wire [5:0] w = $unit::f(~a);
  assign y = w;
endmodule
