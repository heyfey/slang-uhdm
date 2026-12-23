package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram #(parameter int W = 32) (input pk::req_t i, output logic o);
  logic [11:0] r;
  assign r = pk::REQ;
  assign o = ^i;
endmodule
module top (input pk::req_t i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
