package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule
module top (input logic [11:0] i, output logic o, output logic o2);
  ram u(.i(i), .o(o));
  ram #(.W(3)) v(.i(i), .o(o2));
endmodule
