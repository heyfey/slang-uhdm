package b;
  class c;
    function int g();
      return a::A;
    endfunction
  endclass
  parameter int B = 2;
endpackage
package a;
  parameter int A = 1;
endpackage
module top(output int o);
  assign o = b::B;
endmodule
