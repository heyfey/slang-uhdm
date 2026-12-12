module top (input logic [3:0] d, input logic s, output logic [3:0] q, output logic [3:0] r);
  typedef struct {
    struct { logic [3:0] x; logic y; } m[2];
    struct packed { logic [1:0] h; logic [1:0] l; } pk[3];
    union { logic [3:0] w; logic [1:0] n; } un[2];
    struct { logic [3:0] e[2]; logic f; } in[2];
    logic [3:0] plain[2];
    logic b;
  } t_t;
  t_t v;
  t_t arr[2];
  function automatic logic [3:0] pick(input t_t a);
    return a.m[1].x ^ a.in[0].e[1];
  endfunction
  assign v.m[0].x = d;
  assign v.m[1].x = ~d;
  assign v.pk[2].h = d[1:0];
  assign v.un[1].w = d;
  assign v.in[0].e[1] = d;
  assign v.plain[0] = d;
  always_comb begin
    arr[0] = v;
    arr[1] = v;
    arr[1].m[0].y = s;
  end
  assign q = pick(v);
  assign r = arr[1].m[0].x & v.plain[0];
endmodule
