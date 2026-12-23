package pp;
  typedef enum int {A0, A1, NumA} e_t;
endpackage
module top import pp::*; (output logic [NumA+1:0] o);
  assign o = '0;
endmodule
