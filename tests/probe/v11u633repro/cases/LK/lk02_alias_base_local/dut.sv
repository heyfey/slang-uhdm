module m(input logic [3:0] s, output logic [4:0] o);
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t pkt_t;
  function automatic pkt_t f();
    base_t v;
    v.a = s;
    v.b = 1'b1;
    return v;
  endfunction
  assign o = f();
endmodule
