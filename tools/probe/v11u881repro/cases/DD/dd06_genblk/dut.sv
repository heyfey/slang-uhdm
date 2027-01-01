module top;
  sub u();
endmodule

module sub;
  if (1) begin : g
    localparam P = 5;
    localparam P = 7;
  end
endmodule
