package pk;
  typedef struct packed { logic [11:0] req; } req_t;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  localparam req_t REQ = '0;
  assign o = i;
endmodule
module top (input logic i, output logic o);
  ram u(.i(i), .o(o));
endmodule
