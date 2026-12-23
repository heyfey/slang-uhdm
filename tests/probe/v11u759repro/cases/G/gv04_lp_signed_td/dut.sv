package pk;
  class c;
    typedef bit signed [3:0] s_t;
    localparam s_t X = -2;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
