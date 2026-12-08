package p; typedef struct packed { logic [1:0] a; logic b; } s_t; endpackage
module sub #(parameter type T = logic) (output logic o);
  if (1) begin : g
    T r;
    assign r = '0;
  end
  assign o = ^g.r;
endmodule
module top (output logic o);
  sub #(.T(p::s_t)) u (.o(o));
endmodule
