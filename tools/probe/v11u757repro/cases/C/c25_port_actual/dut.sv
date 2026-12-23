package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage

module leaf (input logic [11:0] x, output logic y);
  assign y = ^x;
endmodule
module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  leaf u_leaf(.x(REQ), .y(o));
endmodule

module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
