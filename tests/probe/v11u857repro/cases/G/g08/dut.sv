module top(input a, c, output y, z);
  genvar i;
  wire [2:0] w;
  for (i = 0; i < 3; i = i + 1) begin : g
    not #(1.5) n0 (w[i], a);
  end
  assign y = w[0];
  assign z = w[1];
endmodule
