parameter int unsigned P = 5;
module sub(output logic [25:0] o);
  assign o = P;
endmodule
module dut(output logic [25:0] o1, o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
