module top;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  function automatic int f(input T a);
    return 0;
  endfunction
endmodule
