`define SZ 4
module top(output [3:0] o);
  m u(o);
  defparam u.MASK = 4'b1111;
endmodule
module m #(parameter MASK = `SZ'b0) (output [3:0] o);
  assign o = MASK;
endmodule
