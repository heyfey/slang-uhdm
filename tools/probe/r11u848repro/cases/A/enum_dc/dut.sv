// task 848 grid A: kind enum, escaped name \a::b
module top(input logic i, output logic o);
  typedef enum logic { \a::b , B } e_t;
  e_t v;
  assign v = i ? \a::b : B;
  assign o = (v == \a::b );
endmodule
