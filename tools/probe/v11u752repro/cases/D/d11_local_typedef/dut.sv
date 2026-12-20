package pk; typedef logic [3:0] mubi_t; endpackage
typedef logic [3:0] u_t;
module sub (input u_t a, output logic [3:0] o);
  assign o = a;
endmodule
module top(input logic [3:0] a, output logic [3:0] o); if (0) begin : g sub u(.a(a), .o(o)); end endmodule
