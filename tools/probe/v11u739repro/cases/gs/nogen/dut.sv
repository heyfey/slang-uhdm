package pk;
  typedef bit [15:0] a16_t;
endpackage
module top import pk::*; (input a16_t ai);
  for (genvar g = 0; g < 3; g++) begin : gen
    bit [15:0] ga;
    assign ga = ai + g;
  end
  a16_t m1;
  a16_t m2;
  assign m1 = ai;
  assign m2 = m1;
endmodule
