module sub();
  parameter signed p = 4'd3;
  if (p == 0) begin : g
    wire w;
  end
endmodule
module top();
  sub #(.p(4'd1)) u();
endmodule
