// task 848 grid A: kind enum, escaped name \a[0]
module top(input logic i, output logic o);
  typedef enum logic { \a[0] , B } e_t;
  e_t v;
  assign v = i ? \a[0] : B;
  assign o = (v == \a[0] );
endmodule
