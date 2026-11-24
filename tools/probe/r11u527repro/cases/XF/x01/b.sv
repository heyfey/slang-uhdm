`include "h.svh"
module top;
  typedef enum logic [W:0] {E0 = (W+1)'('d0), E1 = (W+1)'('d1)} e_t;
  e_t x;
  a ua();
endmodule
