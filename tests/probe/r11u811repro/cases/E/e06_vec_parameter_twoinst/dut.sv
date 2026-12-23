module sub(output logic [7:0] o);
  parameter logic [11:0] TBL [3] = '{default: 12'hA53};
  assign o = 8'h0;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
