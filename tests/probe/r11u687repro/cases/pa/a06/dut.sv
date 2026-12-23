module top(input logic [1:0] s, output logic [1:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  e_t [0:1] v;
  assign v = '0;
  assign o = v[s[0]];
endmodule
