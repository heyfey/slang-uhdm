module top();
  typedef int int_t;
  typedef enum int {A=0,B=21,C=22} e_t;
  function e_t f(input integer x);
    integer t; t = x * 7; f = e_t'(t);
  endfunction
  localparam P = f(3);
endmodule
