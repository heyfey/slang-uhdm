module sub(input logic [7:0] a, output logic z);
  assign z = a inside {[8'd100 +/- 8'd5]};
endmodule
module top(input logic [7:0] a, output logic z1, z2);
  sub u1(.a(a), .z(z1));
  sub u2(.a(a), .z(z2));
endmodule
