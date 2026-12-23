class B #(parameter p = 1);
  bit [p-1:0] x;
endclass
`define TD(n, v) typedef B#(v) n;
`TD(Y, 2)
`TD(X, 4)
module top;
  Y u;
  X v;
endmodule
