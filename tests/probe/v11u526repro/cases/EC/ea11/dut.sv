// a ranged member A[2] initialised by a cast, then implicit increments
module top(output logic [3:0] o);
  typedef enum logic [3:0] { A[2] = 4'(3), B, C = 4'(12), D } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
