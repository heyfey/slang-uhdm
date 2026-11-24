// an enum wider than 64 bits: the v1.87 form stays
module top(output logic [69:0] o);
  typedef enum logic [69:0] { A = 70'(5), B = 70'(70'h3_0000_0000_0000_0001), C = 70'(1) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
