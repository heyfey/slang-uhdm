module dut(input logic [2:0] x, y, output logic [17:0] o);
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
  function automatic t_t f(t_t z, logic [2:0] q, logic [1:0] k);
    t_t r;
    r.a[1:0] = q[1:0];
    return r;
  endfunction
  t_t z0;
  assign z0 = {x, y};
  for (genvar i = 0; i < 3; i++) begin : g
    t_t w;
    assign w = f(z0, y, 2'd1);
    assign o[i*6 +: 6] = w;
  end
endmodule
