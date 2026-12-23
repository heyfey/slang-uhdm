typedef enum {A, B} e_t;
module top (output logic [63:0] o);
  logic [$bits(e_t)-1:0] r;
  assign r = '1;
  assign o = r;
endmodule
