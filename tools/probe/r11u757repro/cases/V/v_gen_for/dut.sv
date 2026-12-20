package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  parameter req_t REQ = '0;
endpackage
module ram import pk::*; #(parameter int W = 32) (input logic i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = i ^ r[0];
endmodule
module top (input logic i, output logic [2:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    ram #(.W(k)) u(.i(i), .o(o[k]));
  end
endmodule
