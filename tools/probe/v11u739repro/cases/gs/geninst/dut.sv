package pk;
  typedef bit [15:0] a16_t;
  class user_c;
    a16_t a;
    a16_t b;
  endclass
endpackage
module leaf import pk::*; (input a16_t li);
  a16_t x;
  a16_t y;
  assign x = li;
  assign y = x;
endmodule
module top import pk::*; (input a16_t ai);
  for (genvar g = 0; g < 3; g++) begin : gen
    leaf l (.li(ai));
  end
endmodule
