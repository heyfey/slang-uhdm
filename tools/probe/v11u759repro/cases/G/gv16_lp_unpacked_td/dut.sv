package pk;
  class c;
    typedef bit [1:0] a_t [2];
    localparam a_t X = '{2'd0, 2'd1};
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
