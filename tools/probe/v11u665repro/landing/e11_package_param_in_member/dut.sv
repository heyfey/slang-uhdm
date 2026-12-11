package pk;
  parameter PS = 2;
endpackage
module top(output logic [31:0] o);
  import pk::*;
  typedef enum {A, B = PS, C = pk::PS + 3} e_t;
  e_t e;
  assign o = e;
endmodule
