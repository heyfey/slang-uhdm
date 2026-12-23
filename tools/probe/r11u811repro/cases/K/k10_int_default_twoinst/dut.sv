module sub(output logic [7:0] o);
  localparam int K = 5;
  localparam int TBL [3] = '{default: K};
  assign o = K;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub u1(.o(o1));
  sub u2(.o(o2));
endmodule
