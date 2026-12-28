// task 848 grid A: kind enum, escaped name \int
module top(input logic i, output logic o);
  typedef enum logic { \int , B } e_t;
  e_t v;
  assign v = i ? \int : B;
  assign o = (v == \int );
endmodule
