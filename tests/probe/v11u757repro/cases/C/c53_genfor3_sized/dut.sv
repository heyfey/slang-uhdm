package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = 12'h00f;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  for (genvar k = 0; k < 3; k++) begin : gf
    logic [11:0] t;
    assign t = REQ;
  end
  assign r = gf[0].t;
  assign o = ^r;
endmodule

module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
