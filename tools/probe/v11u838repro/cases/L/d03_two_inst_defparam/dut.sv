module sub(output logic [31:0] o);
  parameter [7:0] P = 5;
  assign o = P;
endmodule
module top(output logic [31:0] o1, output logic [31:0] o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
  defparam u2.P = 9;
endmodule
