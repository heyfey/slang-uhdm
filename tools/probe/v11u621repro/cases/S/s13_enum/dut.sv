module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  typedef enum integer {A = f(3), B} e_t;
  e_t v;
endmodule
