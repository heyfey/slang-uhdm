interface types_if;
  typedef struct packed {
    logic [3:0] a;
    logic [3:0] b;
  } hdr_t;
endinterface
interface u_if(types_if types);
  typedef types.hdr_t hdr_t;
  function automatic logic [7:0] pack(logic [3:0] x);
    hdr_t h;
    h.a = x;
    h.b = ~x;
    return h;
  endfunction
endinterface
module top;
  types_if ti();
endmodule
