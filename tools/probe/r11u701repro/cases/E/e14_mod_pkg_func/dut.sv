package pk; typedef logic [3:0] T; endpackage
module top(input logic [3:0] a, output logic [3:0] y);
  import pk::*;
  function automatic logic [3:0] f(logic [3:0] v);
    T t [2];
    t[0] = v;
    return t[0];
  endfunction
  assign y = f(a);
endmodule
