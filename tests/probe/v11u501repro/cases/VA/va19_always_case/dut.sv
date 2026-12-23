class U;
  static function int f(int a); return a & 3; endfunction
endclass
module top(input logic clk, input int i, output int r);
  always_ff @(posedge clk) begin
    case (U::f(i))
      0: r <= 1;
      default: r <= U::f(i + 1);
    endcase
  end
endmodule
