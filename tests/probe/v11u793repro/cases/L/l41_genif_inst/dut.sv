module sub #(parameter Q = 4'b1x0x) (output [7:0] a);
  assign a = Q;
endmodule
module top(output [7:0] o);
  if (1) begin : g
    sub u(.a(o));
  end
endmodule
