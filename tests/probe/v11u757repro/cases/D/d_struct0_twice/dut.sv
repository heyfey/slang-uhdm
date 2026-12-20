package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t P = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  assign o = ^i;
endmodule

module top (input logic [11:0] i, output logic o, output logic o2);
  ram #(.W(4)) u(.i(i), .o(o));
  ram #(.W(8)) u2(.i(i), .o(o2));
endmodule
