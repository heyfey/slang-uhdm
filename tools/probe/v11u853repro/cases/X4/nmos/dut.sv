module top(output wire [1:0] y, input wire [1:0] a, input wire c);
  nmos n[1:0] (y, a, c);
endmodule
