package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t P = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  assign o = ^i;
endmodule

module top (input logic [11:0] i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : gf
    ram u(.i(i), .o(o[k]));
  end
endmodule
