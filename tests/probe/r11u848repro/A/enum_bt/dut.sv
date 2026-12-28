// task 848 grid A: kind enum, escaped name \`x
module top(input logic i, output logic o);
  typedef enum logic { \`x , B } e_t;
  e_t v;
  assign v = i ? \`x : B;
  assign o = (v == \`x );
endmodule
