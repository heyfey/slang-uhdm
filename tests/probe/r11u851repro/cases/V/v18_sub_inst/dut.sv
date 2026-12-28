module sub(output logic [3:0] u);
  parameter [3:0] P = 4'b0101;
  assign u = $countones(P);
endmodule
module top(output logic [3:0] u1, output logic [3:0] u2);
  sub a (.u(u1));
  sub b (.u(u2));
endmodule
