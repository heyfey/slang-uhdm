package pk;
  typedef logic t_t;
endpackage

module top (input logic d, output logic q);
  task automatic t(input logic a, output logic b);
    pk::t_t x;
    x = a;
    b = x;
  endtask
  always_comb t(d, q);
endmodule
