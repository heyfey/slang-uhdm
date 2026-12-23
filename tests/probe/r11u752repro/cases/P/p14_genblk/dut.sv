package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [3:0] a, output logic [3:0] o);
  if (1) begin : g
    typedef struct packed {
      logic  v;
      mubi_t m;
    } s_t;
    s_t q;
    assign q = '{v: 1'b1, m: a};
    assign o = q.m;
  end
endmodule
