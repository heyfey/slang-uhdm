module sub #(parameter R = 4'b0)(input a, output o);
  if (1) begin : g
    assign o = a ^ a ^ R[0];
  end
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
