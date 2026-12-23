interface types_if;
  typedef struct packed {
    logic [3:0] a;
    logic [3:0] b;
  } hdr_t;
endinterface
module m(types_if types, input logic [3:0] x, output logic [7:0] y);
  typedef types.hdr_t hdr_t;
  function automatic logic [7:0] pack(logic [3:0] v);
    if (v[0]) begin
      hdr_t h;
      h.a = v;
      h.b = ~v;
      return h;
    end
    else begin
      return 8'h0;
    end
  endfunction
  assign y = pack(x);
endmodule
module top(input logic [3:0] x, output logic [7:0] y);
  types_if ti();
  m u(ti, x, y);
endmodule
