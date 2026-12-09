interface types;
  typedef enum logic [1:0] {A, B, C} e_t;
endinterface
module child (types t, input logic [1:0] in1, output logic y1);
  typedef t.e_t e_t;
  e_t n;
  assign n = e_t'(in1);
  assign y1 = (n == 2'd1);
endmodule
module top (input logic [1:0] in1, output logic y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
