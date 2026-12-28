package pa;
  typedef logic t_t;
endpackage

package pk;
  import pa::t_t;
  export pa::t_t;
endpackage

module top (input pk::t_t d, output pk::t_t q);
  assign q = d;
endmodule
