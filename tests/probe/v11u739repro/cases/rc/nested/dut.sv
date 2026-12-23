package pk;
  typedef logic [11:0] r_t;
  class outer_c;
    class inner_c;
      function r_t get();
        get = 12'd1;
        get = get + 12'd2;
      endfunction
    endclass
  endclass
endpackage
module top;
endmodule
