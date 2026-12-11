module sub #(parameter [15:0] P = '0) (output logic [15:0] o);
  assign o = P;
endmodule
module dut (output logic [15:0] o);
  sub #(.P(16'h0102)) u (.o(o));
endmodule
