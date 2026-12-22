// v11u791 grid H: a function whose return is typed by a typedef, the typedef in the module
package q;
endpackage
module top;
  import q::*;
  typedef logic signed [7:0] it_t;
  function automatic it_t fx(int a); fx = it_t'(a); endfunction
  localparam it_t K = fx(3);
endmodule
