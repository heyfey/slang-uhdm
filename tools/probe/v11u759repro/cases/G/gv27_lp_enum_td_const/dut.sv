package pk;
  class c;
    typedef enum bit [1:0] { A0, A1 } e_t;
    localparam e_t X = A1;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
