program m (input logic [1:0] a, int b);
endprogram
module top;
  logic [1:0] a; int b;
  m u (.a(a), .b(b));
endmodule
