package pk;
  typedef bit [7:0] b8_t;
  interface class getter_i;
    pure virtual function b8_t get(b8_t k);
    pure virtual function void put(b8_t k, b8_t v);
  endclass
  class impl_c implements getter_i;
    virtual function b8_t get(b8_t k);
      return k;
    endfunction
    virtual function void put(b8_t k, b8_t v);
    endfunction
  endclass
endpackage
module top;
endmodule
