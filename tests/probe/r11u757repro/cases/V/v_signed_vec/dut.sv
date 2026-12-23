package pk;
  parameter logic signed [7:0] REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic i, output logic o);
  ram u(.i(i), .o(o));
endmodule
