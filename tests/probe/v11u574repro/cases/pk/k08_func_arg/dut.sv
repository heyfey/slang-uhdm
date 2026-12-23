typedef struct packed { logic v; } s_t;
module dut (input s_t [1:0][1:0] a, output logic o);
  function automatic logic f(input s_t [1:0][1:0] x);
    return x[0][0].v;
  endfunction
  assign o = f(a);
endmodule
