package p;
  typedef struct packed { logic a; logic b; logic [3:0] off; } info_t;
  parameter int N = 4;
  parameter info_t [N-1:0] Info = '{ '{a:1'b1, b:1'b0, off:4'd3}, '{a:1'b0, b:1'b1, off:4'd2},
                                     '{a:1'b0, b:1'b0, off:4'd1}, '{a:1'b1, b:1'b1, off:4'd0} };
  parameter info_t [1:0] Pos = '{ '{1'b1, 1'b0, 4'd9}, '{1'b0, 1'b1, 4'd8} };
  parameter info_t One = '{a: 1'b1, b: 1'b1, off: 4'd5};
  parameter logic [N-1:0][3:0] Vec = '{4'd1, 4'd2, 4'd3, 4'd4};
  parameter logic [199:0] Big = {8{25'h155AAFF}};
endpackage
module wild import p::*; (input logic en, input logic [N-1:0][1:0] d, output logic [N-1:0][1:0] x, output logic [3:0] v);
  always_comb begin
    x = d;
    if (en) for (int k = 0; k < N; k++) if (Info[k].a) x[k] = 2'b11;
  end
  assign v = Vec[1] ^ One.off ^ Pos[0].off;
endmodule
module expl import p::Info, p::N; (input logic [N-1:0][1:0] d, output logic [N-1:0][1:0] x);
  for (genvar i = 0; i < N; i++) begin : g
    if (Info[i].b) begin : on
      assign x[i] = d[i];
    end else begin : off
      assign x[i] = {1'b0, Info[i].off[0]};
    end
  end
endmodule
module qual (input logic [1:0] s, output logic [5:0] o, output logic [24:0] w [2]);
  assign o = p::Info[s];
  for (genvar i = 0; i < 2; i++) begin : g
    assign w[i] = p::Big[i*25 +: 25];
  end
endmodule
module none (input logic a, output logic b);
  assign b = a;
endmodule
module top (input logic en, input logic [1:0] s, input logic [p::N-1:0][1:0] d,
            output logic [p::N-1:0][1:0] x0, x1, x2, output logic [3:0] v0, v1, output logic [5:0] o, output logic [24:0] w [2], output logic b);
  wild w0 (.en(en), .d(d), .x(x0), .v(v0));
  expl e0 (.d(d), .x(x1));
  wild w1 (.en(en), .d(d), .x(x2), .v(v1));
  qual q0 (.s(s), .o(o), .w(w));
  none n0 (.a(en), .b(b));
endmodule
