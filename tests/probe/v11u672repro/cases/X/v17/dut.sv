package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic byte f(input e_t e);
    return e.name[0];
  endfunction
endpackage
module top;
endmodule
