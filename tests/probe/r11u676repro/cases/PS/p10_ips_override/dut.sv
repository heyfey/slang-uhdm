module sub #(parameter [10:0] r = 11'b10110011101) (output logic [3:0] o);
  assign o = r[7 -: 4];
endmodule
module top (output logic [3:0] o1, output logic [3:0] o2);
  sub #(.r(11'b01001100010)) u1 (.o(o1));
  sub u2 (.o(o2));
endmodule
