module top #(parameter S = 2)(output logic [31:0] o);
  enum {A, B = S, C} e;
  assign o = e;
endmodule
