package p;
  typedef struct packed {
    logic [3:0] page;
    logic [7:0] addr;
  } pa_t;
  parameter pa_t Base = '{page: 4'd2, addr: 8'h40};
endpackage
module leaf import p::*; #(parameter int Off = 1, parameter type T = logic [3:0])
  (input logic [11:0] d, output logic [11:0] q, r, s, output logic e);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam pa_t Cur  = '{page: 4'(i + Off), addr: 8'h10};
    localparam pa_t Cat  = {4'(i), 8'hA5};
    localparam pa_t Same = Base;
    localparam T    Tv   = '0;
    if (Cur == Base) begin : g_hit
      assign e = 1'b1;
    end
    logic [11:0] w;
    assign w = d ^ Cat;
  end
  if (1) begin : h
    localparam pa_t Lit = '{page: 4'd3, addr: 8'd7};
    localparam pa_t Unread = '{page: 4'hF, addr: 8'hFF};
    assign q = Lit;
    assign r = {Lit.page, Lit.addr};
  end
  assign s = g[0].w | g[1].w;
  if (Off != 2) begin : ne
    assign e = 1'b0;
  end
endmodule
module top (input logic [11:0] d, output logic [11:0] q0, q1, r0, r1, s0, s1, output logic e0, e1);
  leaf u0 (.d(d), .q(q0), .r(r0), .s(s0), .e(e0));
  leaf #(.Off(1), .T(logic [7:0])) u1 (.d(d), .q(q1), .r(r1), .s(s1), .e(e1));
endmodule
