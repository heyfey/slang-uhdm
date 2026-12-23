module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u x; logic [1:0] y;
  for (genvar i = 0; i < 2; i++) begin : g
    assign y = x matches tagged b 8'd9 ? 2'd1 : 2'd0;
  end
endmodule
