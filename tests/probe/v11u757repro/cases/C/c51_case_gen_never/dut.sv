package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule

module top #(parameter int S = 2) (input logic [11:0] i, output logic o);
  case (S)
    0: begin : g ram u(.i(i), .o(o)); end
    default: begin : h assign o = 1'b0; end
  endcase
endmodule
