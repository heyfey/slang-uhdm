// a typedef cast that truncates, a nested typedef cast
module top(output logic [3:0] o);
  typedef logic [2:0] t3;
  typedef logic [3:0] t4;
  typedef enum t4 { A = t3'(9), B = t4'(18), C = t4'(t3'(15)) } e_t;
  e_t e;
  assign e = A;
  assign o = e;
endmodule
