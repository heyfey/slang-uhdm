interface types_if;
  typedef struct packed {
    logic [3:0] a;
    logic [3:0] b;
  } hdr_t;
endinterface
module m(types_if types, input logic [3:0] x, output logic [7:0] y);
  typedef types.hdr_t hdr_t;
  always_comb begin
    hdr_t h;
    h.a = x;
    h.b = ~x;
    y = h;
  end
endmodule
module top(input logic [3:0] x, output logic [7:0] y);
  types_if ti();
  m u(ti, x, y);
endmodule
