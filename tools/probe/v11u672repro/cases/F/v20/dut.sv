package aa;
  function automatic logic [3:0] f;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    f = v;
  endfunction
endpackage
package bb;
  import aa::*;
  function automatic logic [3:0] g(input logic [3:0] x);
    return f(x);
  endfunction
endpackage
module top;
endmodule
