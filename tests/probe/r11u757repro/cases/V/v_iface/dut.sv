package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
interface ifc import pk::*; #(parameter int W = 32) ();
  logic [11:0] r;
endinterface
module top (input logic i, output logic o);
  ifc u();
  assign o = i;
endmodule
