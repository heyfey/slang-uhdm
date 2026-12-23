module ch #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] q);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } s_t;
  if (EN) begin : g
    logic [7:0] v;
    s_t s;
    always_comb begin
      v = '0;
      v[7] = x[0];
      s = '0;
      s.hi = x[3:0];
      s.lo[0] = x[4];
    end
    assign o = v;
    assign q = s;
  end
endmodule
module top (input logic [7:0] x, output logic [7:0] o0, output logic [7:0] q0, output logic [7:0] o1, output logic [7:0] q1);
  ch u0 (.x(x), .o(o0), .q(q0));
  ch u1 (.x(~x), .o(o1), .q(q1));
endmodule
