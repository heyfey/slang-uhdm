package pk;
  typedef bit [11:0] r_t;
endpackage
module top (output pk::r_t o);
  import pk::*;
  function automatic pk::r_t get();
    get = 12'd1;
    get = get + 12'd2;
  endfunction
  assign o = get();
endmodule
