package pk;
  class c;
    typedef logic [7:0] b_t;
    localparam b_t X = 8'hA5;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
