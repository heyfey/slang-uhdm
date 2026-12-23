package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input pk::req_t i, output logic o);
  assign o = ^i;
endmodule
module top (input pk::req_t i, output logic o);
  logic o2;
  if (0) begin : g
    ram u(.i(i), .o(o2));
  end
  ram v(.i(i), .o(o));
endmodule
