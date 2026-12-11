module sub #(parameter type T = int) (output int r);
  typedef bit signed [15:0] short_t;
  always_comb begin
    r = 0;
    case (type(T))
      type(int): r = 1;
      type(logic [7:0]): r = 2;
      default: ;
    endcase
    if (type(T) == type(byte)) r = 3;
    if (type(shortint) == type(short_t)) r = 4;
  end
endmodule
module top(output int a, output int b, output int c);
  if (1) begin : g
    sub #(.T(logic [7:0])) u1(.r(a));
    sub u2(.r(b));
  end
  sub #(.T(byte)) u3(.r(c));
endmodule
