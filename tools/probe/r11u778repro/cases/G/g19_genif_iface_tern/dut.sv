package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
endpackage
interface ifc #(parameter p::s_t C = '{a: 8'h2, n: 11}) ();
  logic [7:0] v;
  if (1) begin : g
    assign v = (C.a == 8'h2) ? 8'd3 : 8'd4;
  end
endinterface
module top(output logic [7:0] o); ifc i(); assign o = i.v; endmodule
