class C;
  logic [3:0] property_like;
  function void set(logic [3:0] v);
    property_like = v;
  endfunction
endclass

module top(input logic clk, a, b);
  C c = new;
  initial c.set(4'h1);
endmodule
