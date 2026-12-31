module sub();
  parameter p = 1'b0;
  if (p == 12.12) begin : g
    wire w;
  end
endmodule

module top();
  sub #(.p(1)) u1();
  sub u2();
endmodule
