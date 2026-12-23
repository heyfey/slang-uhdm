package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t P = '0;
  parameter logic [3:0] Q = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  assign o = ^i;
endmodule

module top (input logic [11:0] i, output logic o);
  ram u(.i(i), .o(o));
endmodule
