package Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  function automatic T Tsum(input T driver);
    Tsum.r = 0.0;
  endfunction
endpackage
module top;
endmodule
