package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
package pk2;
  import pk::*;
  parameter int Q = 1;
endpackage
module ram import pk2::*; import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic i, output logic o);
  ram u(.i(i), .o(o));
endmodule
