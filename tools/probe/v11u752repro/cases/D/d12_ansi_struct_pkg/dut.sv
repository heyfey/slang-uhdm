package pk; typedef struct packed { logic [3:0] x; } st_t; endpackage
module sub import pk::*; (input st_t a, output logic [3:0] o);
  assign o = a.x;
endmodule
module top(input logic [3:0] a, output logic [3:0] o); if (0) begin : g sub u(.a('{x: a}), .o(o)); end endmodule
