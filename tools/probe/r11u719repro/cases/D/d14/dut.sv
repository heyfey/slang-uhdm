typedef struct {
  real r;
  bit [31:0] data;
} T;
function automatic T Tres(input T driver[]);
  Tres.r = 0.0;
endfunction
nettype T narrowTsum with Tres;
module top;
  narrowTsum net1;
endmodule
