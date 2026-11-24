// v11u530 attack IM: an imported parameter that is an unpacked array of structs, read by element
package pkg;
  typedef struct packed { logic [95:0] w; logic [3:0] n; } e_t;
  parameter e_t TAB [2] = '{'{w: 96'd1, n: 4'h1}, '{w: 96'd2, n: 4'h2}};
endpackage
module top import pkg::*; (output logic [3:0] o);
  assign o = TAB[1].n;
endmodule
