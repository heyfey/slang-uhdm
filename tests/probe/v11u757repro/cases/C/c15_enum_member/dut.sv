package pk;
  typedef enum logic [3:0] { A = 4'h1, B = 4'h2 } e_t;
  typedef struct packed { e_t e; logic [7:0] b; } req_t;
  parameter req_t REQ = '0;
endpackage

module ram import pk::*; #(parameter int W = 32) (input logic [11:0] i, output logic o);
  logic [11:0] r;
  assign r = REQ;
  assign o = ^r;
endmodule

module top (input logic [11:0] i, output logic o);
  if (0) begin : g
    ram u(.i(i), .o(o));
  end else begin : h
    assign o = 1'b0;
  end
endmodule
