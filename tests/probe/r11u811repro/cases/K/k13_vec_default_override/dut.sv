module sub #(parameter logic [7:0] K = 8'hA5) (output logic [7:0] o);
  localparam logic [7:0] TBL [3] = '{default: K};
  assign o = K;
endmodule
module dut(output logic [7:0] o1, output logic [7:0] o2);
  sub #(.K(8'h3C)) u1(.o(o1));
  sub u2(.o(o2));
endmodule
