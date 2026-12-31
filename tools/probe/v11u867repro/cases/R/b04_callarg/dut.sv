module top;
  parameter p = 1;
  if ($rtoi(1.5) == p) begin : g
    wire w;
  end
endmodule
