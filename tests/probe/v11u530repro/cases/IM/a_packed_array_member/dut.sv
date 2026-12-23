// v11u530 attack IM: a struct member that is a 2x40-bit packed array (80 bits)
package pkg;
  typedef struct packed { logic [1:0][39:0] w; logic [3:0] n; } e_t;
  parameter e_t P = '{w: '{40'd1, 40'd2}, n: 4'h1};
endpackage
module top import pkg::*; (output logic [3:0] o);
  assign o = P.n;
endmodule
