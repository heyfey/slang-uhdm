package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
interface ifc #(parameter p::s_t C = p::B) ();
  logic [31:0] o, o2;
  if (1) begin : g
    assign o = C.n;
  end
  if (1) begin : h
    assign o2 = C.n;
  end
endinterface
module top(output logic [31:0] o); ifc i(); assign o = i.o ^ i.o2; endmodule
