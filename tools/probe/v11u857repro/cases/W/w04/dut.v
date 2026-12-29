module top(input a, output [3:0] z);
  function logic [3:0] f;
    input [3:0] x;
    f = x;
  endfunction
  assign z = f({4{a}});
endmodule
