package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage

interface ifc import pk::*; #(parameter int W = 32) (input logic [11:0] i);
  logic [11:0] r;
  assign r = REQ;
endinterface
module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    ifc u(.i(i));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
