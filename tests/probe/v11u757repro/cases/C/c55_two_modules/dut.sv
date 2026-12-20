package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule

module ram2 import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule

module top (input logic [11:0] i, output logic o);
  logic o2;
  if (0) begin : g
    ram u(.i(i), .o(o));
    ram2 u2(.i(i), .o(o2));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
