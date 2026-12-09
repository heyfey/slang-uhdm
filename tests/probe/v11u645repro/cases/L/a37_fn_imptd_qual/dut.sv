package p;
  typedef logic [3:0] t;
endpackage
module top(output logic [3:0] o);
  import p::*;
  let A = 1;
  function automatic p::t f();
    return A;
  endfunction
  assign o = f();
endmodule
