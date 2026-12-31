module sub();
  parameter signed p = 1'b0;
  if (p == 0) begin : g
    wire w;
  end
endmodule
module top();
  sub #(.p(5)) u();
endmodule
