package p;
  typedef enum logic [2-1:0] {A = 2'b00, B = 2'b01} e_t;
  typedef struct packed {e_t f; logic [7:0] a;} s_t;
endpackage
module dut import p::*; (input logic [3:0] x, output logic y);
  assign y = x[0];
endmodule
