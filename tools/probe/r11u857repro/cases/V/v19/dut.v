module top(input [3:0] a, output [3:0] z);
  function logic [3:0] f(input [3:0] x);
    logic [3:0] t;
    t = ~x;
    f = t;
  endfunction
  assign z = f(a);
endmodule
