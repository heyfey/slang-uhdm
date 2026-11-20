module a13_typedef_dims #(parameter int P = 3, parameter int Q = 2) ();
  typedef logic [3:0] t_a [P];
  t_a x;
  t_a y [Q];
  t_a z [2];
  typedef logic [3:0] t_l [4];
  t_l u [Q];
endmodule
