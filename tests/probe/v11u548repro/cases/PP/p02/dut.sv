module m #(parameter int A = 1, int B = 2) (output logic [31:0] o);
  assign o = A + B;
endmodule
module dut (output logic [31:0] o, output logic [31:0] q);
  m #(.B(5)) u (.o(o));
  m #(.A(3)) v (.o(q));
endmodule
