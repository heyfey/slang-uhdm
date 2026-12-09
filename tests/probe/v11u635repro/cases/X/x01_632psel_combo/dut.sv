package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [1:0] m; } s_t;
endpackage
module ch #(parameter W = 8) (input logic [W-1:0] di, output logic [W-1:0] o);
  assign o = di;
endmodule
module top #(parameter D = 8, parameter K = 1) (input logic [D-1:0] d, output logic [7:0] y, output logic [7:0] z);
  q::s_t s;
  assign z = s;
  for (genvar n = 0; n < K; n++) begin : g
    ch #(.W(D/K*(n+1))) u (.di(d[D/K*(n+1)-1:0]), .o(y));
  end
endmodule
