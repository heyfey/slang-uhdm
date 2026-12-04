// $unit:: calls from modules named with upper and lower case
function automatic logic [5:0] f(logic [5:0] a);
  return {a[2:0], a[5:3]};
endfunction
module Zed(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(a);
endmodule
module abc(input logic [5:0] a, output logic [5:0] z);
  assign z = $unit::f(~a);
endmodule
module dut(input logic [5:0] a, output logic [5:0] z, output logic [5:0] y);
  Zed u1(.a(a), .z(z));
  abc u2(.a(a), .z(y));
endmodule
