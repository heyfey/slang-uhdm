module top();
  typedef int int_t;
  typedef enum int {A=0,B=21,C=22} e_t;
  function logic signed [31:0] f(input integer x);
    return -(x | 1);
  endfunction
  localparam P = f(3);
endmodule
