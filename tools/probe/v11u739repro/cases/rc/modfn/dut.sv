package pk;
  typedef logic [11:0] r_t;
endpackage
module top (output pk::r_t o);
  function automatic pk::r_t get();
    get = 12'd1;
    get = get + 12'd2;
  endfunction
  assign o = get();
endmodule
