module dut(input logic [15:0] x, output logic [6:0] f, output logic g);
  typedef struct packed { logic [6:0] d; logic w; } o_t;
  function automatic logic [6:0] f1(input o_t arr [2]);
    return arr[1].d;
  endfunction
  function automatic logic f2(o_t arr [2]);
    return arr[0].w;
  endfunction
  o_t a [2];
  always_comb begin
    a[0] = x[7:0]; a[1] = x[15:8];
    f = f1(a);
    g = f2(a);
  end
endmodule
