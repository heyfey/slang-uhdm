`define SEL(q, i) q``.value[i]
`define NM(p, s) p``_``s
`define FLAG(k, OP) (!(k & NO``OP))
`define DECL(n, w) logic [w``-1:0] n``_r
`define CAT(a, b) a``b
typedef struct packed { logic [7:0] value; } v_t;
module y01 #(parameter int NOEEEEE = 3, parameter int NOX = 1)
           (input v_t rq, input logic [3:0] k, input logic [7:0] `NM(in, a),
            output logic [7:0] `NM(out, bb));
  `DECL(st, 8);
  wire x = `SEL(rq, 3) & `SEL(rq, 0);
  wire y = `FLAG(k, EEEEE) | `FLAG(k, X);
  assign `NM(out, bb) = {7'd0, x & y} + `NM(in, a) + `CAT(st, _r) + `CAT(8, 'd1);
  always_comb st_r = `SEL(rq, 7:0);
endmodule
