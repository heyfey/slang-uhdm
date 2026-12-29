module top;
  reg c;
  integer i;
  if (1) begin : g
    initial begin : b
      #1 disable b;
    end
  end
endmodule
