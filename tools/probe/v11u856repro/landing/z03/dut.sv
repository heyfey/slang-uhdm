module top(input logic [7:0] a, output logic [7:0] y, output logic [7:0] z);
  typedef byte b_t;
  always_comb begin
    y = '0;
    for (byte unsigned i = 0, j = 7; i < 8; i++, j--) y[i] = a[j];
    for (shortint s = 3; s >= 0; s--) y[s] = ~y[s];
    for (longint unsigned l = 0; l < 2; l++) y[l] = 1'b0;
  end
  function automatic logic [7:0] f(input logic [7:0] x);
    f = x;
    for (integer k = 0; k < 8; k = k + 1) f[k] = x[7-k];
    for (b_t t = 0; t < 2; t++) f[t] = 1'b1;
    for (time tm = 0; tm < 2; tm++) f[tm] = 1'b0;
  endfunction
  if (1) begin : g
    always_comb begin
      z = f(a);
      for (bit [2:0] n = 0; n < 7; n++) z[n] = z[n+1];
    end
  end
endmodule
