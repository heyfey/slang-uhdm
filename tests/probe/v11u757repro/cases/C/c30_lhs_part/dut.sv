package pk;
  typedef struct packed { logic [5:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r[5:0] = REQ;
  assign r[11:6] = i[5:0];
  assign o = ^r;
endmodule

module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
