// wide base (40 bits), cast wider than 32
module top(output logic [39:0] o);
  typedef enum logic [39:0] { A = 40'('h1_0000_0001), B = 40'(5) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
