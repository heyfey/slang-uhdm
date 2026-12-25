package pk;
  typedef struct packed {
    logic n;
    logic [3:0] s;
  } r_t;
  typedef struct packed {
    r_t [3:0] q;
    logic [1:0] k;
  } c_t;
endpackage

module sub #(parameter int P = 1) (input pk::c_t c, output logic [3:0] o);
  if (P == 1) begin : g
    assign o[1:0] = c.q[1].s[c.k+:2];
  end
endmodule

module top (input pk::c_t c, output logic [3:0] o);
  sub u (.c(c), .o(o));
endmodule
