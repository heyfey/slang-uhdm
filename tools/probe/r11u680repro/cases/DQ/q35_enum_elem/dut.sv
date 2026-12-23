module top(output logic [1:0] o);
  typedef enum logic [1:0] { A, B, C } e_t;
  e_t m [0:3];
  assign m = '{default: B};
  assign o = m[0];
endmodule
