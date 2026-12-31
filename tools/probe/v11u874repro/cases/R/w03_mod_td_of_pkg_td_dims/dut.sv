package pk;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
module dut;
  typedef pk::e_t [3:0] emap_t;
  function automatic emap_t f();
    return '0;
  endfunction
endmodule
