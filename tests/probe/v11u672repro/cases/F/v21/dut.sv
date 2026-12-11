module top;
  class C;
    function logic [3:0] m;
      input logic [3:0] a;
      reg [$bits(a)-1:0] v;
      v = a;
      m = v;
    endfunction
  endclass
endmodule
