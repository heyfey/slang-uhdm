package p;
  function automatic int f;
    input int a;
    byte b = 8'd3;
    bit [1:0] bb = 2'b10;
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
