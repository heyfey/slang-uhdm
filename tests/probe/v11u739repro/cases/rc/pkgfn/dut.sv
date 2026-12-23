package pk;
  typedef logic [11:0] r_t;
  function automatic r_t get();
    get = 12'd1;
    get = get + 12'd2;
  endfunction
endpackage
module top;
endmodule
