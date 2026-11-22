module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  logic [7:0] d;
  if (1) begin : g
    u x;
    assign x = tagged b d;
  end
endmodule
