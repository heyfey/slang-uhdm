package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
  parameter logic [7:0] V = '0;
endpackage
module ram import pk::*; (input logic [11:0] i, output logic o);
  logic [11:0] r;
  logic [7:0] v;
  assign r = REQ;
  assign v = V;
  assign o = ^r ^ ^v;
endmodule
module mid (input logic [11:0] i, output logic o);
  ram u(.i(i), .o(o));
endmodule
module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    mid u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
