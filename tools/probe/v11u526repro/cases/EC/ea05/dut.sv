// x / z operands: the v1.87 form stays
module top(output logic [3:0] o);
  typedef enum logic [3:0] { A = 4'('x), B = 4'(4'b1x0x), C = 4'('d3) } e_t;
  e_t e;
  assign e = C;
  assign o = e;
endmodule
