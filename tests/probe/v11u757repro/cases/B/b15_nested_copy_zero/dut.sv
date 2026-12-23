package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input req_t i, output logic o);
  assign o = ^i;
endmodule
module mid (input pk::req_t i, output logic o);
  ram u(.i(i), .o(o));
endmodule
module top (input pk::req_t i, output logic o);
  if (0) begin : g
    mid u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
