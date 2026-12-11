module m #(parameter P = 5) (output logic [3:0] o);
  typedef enum logic [3:0] { C = P, D } e_t;
  assign o = C;
endmodule
module dut (output logic [3:0] o1, o2);
  m #(.P(3)) u1 (.o(o1));
  m #(.P(7)) u2 (.o(o2));
endmodule
