// task 848 grid A: kind enum, escaped name \9num
module top(input logic i, output logic o);
  typedef enum logic { \9num , B } e_t;
  e_t v;
  assign v = i ? \9num : B;
  assign o = (v == \9num );
endmodule
