module leaf #(parameter type t = logic [7:0]) (input t i, output logic [7:0] o);
  assign o = 8'(i);
endmodule
module dut #(parameter int P = 1) (output logic [7:0] o);
  typedef enum logic [7:0] {A, B, C} e_t;
  leaf u (.i(e_t'(P)), .o(o));
endmodule
