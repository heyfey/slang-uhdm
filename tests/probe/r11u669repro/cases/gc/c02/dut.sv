// module twice assign and always
module child(input logic a, input logic b, output logic y, output logic z);
  assign y = a & b;
  always_comb z = a | b;
endmodule
module top(input logic a, input logic b, output logic [1:0] y, output logic [1:0] z);
  child u0(.a(a), .b(b), .y(y[0]), .z(z[0]));
  child u1(.a(b), .b(a), .y(y[1]), .z(z[1]));
endmodule
