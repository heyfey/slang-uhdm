module dut #(parameter int unsigned S = 3) (output int unsigned o0, o3);
  function automatic int unsigned f(int unsigned a); return a * 2; endfunction
  typedef int unsigned t_t [4];
  t_t P;
  assign P = '{(S + 0), f(S), (S + 2), (S + 3)};
  assign o0 = P[0];
  assign o3 = P[3];
endmodule
