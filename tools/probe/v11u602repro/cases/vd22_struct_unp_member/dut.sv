module top #(parameter int N = 3)(output int o);
  typedef struct { int m [N-1:0]; } s_t;
  function automatic int fs();
    s_t la [N-1:0];
    la[0].m[0] = 1;
    return la[0].m[0];
  endfunction
  assign o = fs();
endmodule
