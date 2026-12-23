package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module top import pk::*; (input req_t i, output logic o);
  assign o = ^i;
endmodule
