module dut #(parameter bit G = 1) (input logic [2:0] x, y, output logic [5:0] o);
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
  function automatic t_t f(t_t z, logic [2:0] q, logic [1:0] k);
    t_t r;
    r = z;
    r.a[1:0] = q[1:0];
    return r;
  endfunction
  t_t z0;
  assign z0 = {x, y};
  if (G) begin : g
    t_t w;
    assign w = f(z0, y, x[1:0]);
    assign o = w;
  end
endmodule
