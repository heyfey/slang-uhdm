typedef enum {A, B} e_t;
module top (output logic [63:0] o);
  assign o = 64'($bits(e_t));
endmodule
