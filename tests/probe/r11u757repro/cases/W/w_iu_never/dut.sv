package pk;
  
  parameter int REQ = 5;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic [31:0] i, output logic o);
  logic [31:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule
module top (input logic [31:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
