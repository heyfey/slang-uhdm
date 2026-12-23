module top (input int a, output int y [2]);
  for (genvar r = 0; r < 2; r++) begin : g
    int s, f;
    assign s = a;
    assign f = s;
    assign y[r] = f;
  end
endmodule
