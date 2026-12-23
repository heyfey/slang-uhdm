// v11u550 F/fa13_enum_ret
module gate(w);
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic e_t bar(integer a);
    bar = e_t'(a);
  endfunction
  output e_t w = bar(2);
endmodule
