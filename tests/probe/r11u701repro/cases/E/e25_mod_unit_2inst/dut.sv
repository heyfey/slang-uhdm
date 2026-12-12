typedef logic [3:0] T;
module sub(output logic [3:0] y);
  T t [2];
  assign y = t[0];
endmodule
module top(output logic [3:0] y, z);
  sub u1(y);
  sub u2(z);
endmodule
