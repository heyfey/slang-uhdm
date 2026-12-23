module sub;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  u_t evt [3];
endmodule
module dut;
  for (genvar g = 0; g < 3; g++) begin : gf
    sub s ();
  end
  sub t ();
endmodule
