// task 848 grid A: kind enum, escaped name \$10
module top(input logic i, output logic o);
  typedef enum logic { \$10 , B } e_t;
  e_t v;
  assign v = i ? \$10 : B;
  assign o = (v == \$10 );
endmodule
