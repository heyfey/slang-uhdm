module top(output [7:0] o);
  parameter P = 4'b1x0x;
  if (1) begin : g
    assign o = P;
  end
endmodule
