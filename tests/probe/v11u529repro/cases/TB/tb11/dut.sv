module top(input logic sel, output logic [3:0] o);
  typedef struct packed { logic a; logic [2:0] b; } s_t;
  typedef s_t sarr_t [2];
  function automatic s_t f(input logic s);
    sarr_t v;
    v[0] = '{a: 1'b1, b: 3'd2};
    v[1] = '{a: 1'b0, b: 3'd5};
    return v[s];
  endfunction
  assign o = f(sel);
endmodule
