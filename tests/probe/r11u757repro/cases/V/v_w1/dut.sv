package pk;
  parameter logic REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
