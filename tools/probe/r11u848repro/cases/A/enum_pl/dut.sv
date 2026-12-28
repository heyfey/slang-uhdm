// task 848 grid A: kind enum, escaped name \abc
module top(input logic i, output logic o);
  typedef enum logic { \abc , B } e_t;
  e_t v;
  assign v = i ? \abc : B;
  assign o = (v == \abc );
endmodule
