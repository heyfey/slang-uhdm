package p;
  function automatic int f;
    input int a;
    int k = a;
    begin
      k = k + 1;
    end
    return k;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
