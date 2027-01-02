module top();
  parameter WIDTH = 4;
  parameter RESET = {WIDTH{1'b0}};
  logic [WIDTH-1:0] q = RESET;
endmodule
