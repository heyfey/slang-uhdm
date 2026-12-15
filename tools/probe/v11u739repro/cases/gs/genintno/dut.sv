package pk;
  typedef int unsigned u_t;
endpackage
module top import pk::*; (input u_t ai);
  for (genvar g = 0; g < 3; g++) begin : gen
    int unsigned ga;
    assign ga = ai + g;
  end
  u_t m1;
  u_t m2;
  assign m1 = ai;
  assign m2 = m1;
endmodule
