module top;
  parameter p = 1;
  if (p == $rtoi(1.5 + 0.5)) begin : g
    wire w;
  end
endmodule
