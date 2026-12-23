package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic i, output logic o, output logic o2);
  ram #(.W(8)) u(.i(i), .o(o));
  ram v(.i(i), .o(o2));
endmodule
