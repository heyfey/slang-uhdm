interface ifc(input logic [3:0] d);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic [1:0] z; } out_t;
    out_t v;
    assign v = d;
  end
  logic q;
  assign q = g.v.x.a[0] ^ g.v.z[1];
endinterface
module top(input logic [3:0] d, output logic o);
  ifc i (.d(d));
  assign o = i.q;
endmodule
