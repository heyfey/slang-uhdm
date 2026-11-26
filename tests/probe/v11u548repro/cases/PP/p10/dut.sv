module m #(int A = 1, parameter B = 2, int C = 3) (output logic [31:0] o);
  assign o = A + B + C;
endmodule
module dut (output logic [31:0] o);
  m #(.C(7)) u (.o(o));
endmodule
