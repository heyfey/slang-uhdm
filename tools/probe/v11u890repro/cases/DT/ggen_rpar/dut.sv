module top(input a, output b);
  parameter real RP = 1.5;
  if (1) begin : g
    not #(RP) n (b, a);
  end
endmodule
