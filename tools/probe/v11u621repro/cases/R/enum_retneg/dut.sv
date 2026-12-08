module top();
  typedef int int_t;
  typedef enum int {A=0,B=21,C=22} e_t;
  function e_t f(input integer x);
    return e_t'(-(x|1));
  endfunction
  localparam P = f(3);
endmodule
