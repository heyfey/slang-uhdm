module ch #(parameter S = 2)(output logic [31:0] q);
  typedef enum {A, B = S, C} e_t;
  e_t e;
  assign q = e;
endmodule
module top(output logic [31:0] o [3]);
  ch #(.S(5)) c0 (.q(o[0]));
  ch #(.S(7)) c1 (.q(o[1]));
  ch c2 (.q(o[2]));
endmodule
