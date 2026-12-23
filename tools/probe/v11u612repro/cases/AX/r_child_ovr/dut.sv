module m #(parameter int X = 1) (output int o);
  localparam int Y = X + 1;
  assign o = Y;
endmodule
module top(output int o);
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  m #(.X(P)) u(o);
endmodule
