module top(output [23:0] o);
  parameter P = "abc";
  if (1) begin : g
    assign o = P;
  end
endmodule
