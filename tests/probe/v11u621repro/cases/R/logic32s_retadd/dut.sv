module top();
  typedef int int_t;
  typedef enum int {A=0,B=21,C=22} e_t;
  function logic signed [31:0] f(input integer x);
    integer t; t = x - 2; return t + 20;
  endfunction
  localparam P = f(3);
endmodule
