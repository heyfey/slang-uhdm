package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t P = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  assign o = ^i;
endmodule

module top #(parameter bit E = 1) (input logic [11:0] i, output logic o);
  if (E) begin : gi
    ram u(.i(i), .o(o));
  end else begin : gn
    assign o = 1'b0;
  end
endmodule
