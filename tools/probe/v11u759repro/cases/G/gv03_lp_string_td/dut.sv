package pk;
  class c;
    typedef string s_t;
    localparam s_t X = "ab";
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
