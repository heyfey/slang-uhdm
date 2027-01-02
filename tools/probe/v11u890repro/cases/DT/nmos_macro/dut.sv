`define DL 3
module top(input a, output b);
  nmos #`DL g (b, a, a);
endmodule
