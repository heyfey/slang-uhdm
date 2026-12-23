package p;
  typedef struct packed { logic [7:0] a; int unsigned n; } s_t;
  localparam s_t B = '{a: 8'd2, n: 11};
endpackage
interface ifc #(parameter p::s_t C = p::B) ();
  logic [31:0] o;
  if (1) begin : g
    assign o = C.n;
  end
endinterface
module top #(parameter p::s_t CFG = p::B) (output logic [31:0] o, output logic [31:0] o2);
  ifc i();
  assign o = i.o;
  if (1) begin : gd
    assign o2 = CFG.n;
  end
endmodule
