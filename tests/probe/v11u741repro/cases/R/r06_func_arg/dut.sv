class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
typedef B#(32) X;
typedef B#(64) Y;
module top;
  function int f(Y a);
    return 0;
  endfunction
endmodule
