module sub #(parameter [1:0][7:0] P = '0) (output logic [15:0] o);
  assign o = P;
endmodule
module dut (output logic [15:0] o);
  sub #(.P(16'h0102)) u (.o(o));
endmodule
