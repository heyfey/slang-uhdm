`define SZ 4
module top(output [3:0] o, output [3:0] o2);
  m #(.MASK(4'b1111)) u(o);
  m u2(o2);
endmodule
module m #(parameter MASK = `SZ'b0) (output [3:0] o);
  assign o = MASK;
endmodule
