module m #(parameter A = 1, B = 2) (output logic [31:0] o);
  assign o = A + B;
endmodule
module dut (output logic [31:0] o);
  m #(.B(5)) u (.o(o));
endmodule
