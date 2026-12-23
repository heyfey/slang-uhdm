package up;
  typedef logic signed [63:0] it_t;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(it_t) tr;
      f = 1;
    end
  endfunction
endpackage
module sub;
  import up::*;
endmodule
module top;
  import up::*;
  sub s1();
  sub s2();
endmodule
