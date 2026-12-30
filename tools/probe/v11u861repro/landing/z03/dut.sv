module top(input logic [3:0] a, output logic [3:0] y);
  int i;
  int j;
  always_comb begin
    y = '0;
    i = 0;
    for (; i < 4; i++) y[i] = a[i];
    for (i = $start_idx(a); i < 4; i = i + 1) y[i] = ~a[i];
  end
  initial begin
    j = 0;
    for (;;) begin
      if (j > 2) break;
      j++;
    end
  end
endmodule
