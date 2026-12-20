package pk;
  
  parameter int REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic [31:0] i, output logic o);
  logic [31:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule
module top (input logic [31:0] i, output logic o);
  ram u(.i(i), .o(o));
endmodule
