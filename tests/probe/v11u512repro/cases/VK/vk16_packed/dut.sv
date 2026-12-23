module top();
  logic [3:0][7:0] v;
  initial v = '{3: 8'hff, default: 8'h0};
endmodule
