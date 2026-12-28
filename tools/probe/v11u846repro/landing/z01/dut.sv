module y01(input logic [3:0] a, b, output logic [7:0] y, z, output logic [3:0] w);
  let ext(x) = 8'(x);
  let sx(x, n = 1) = signed'(x) >>> n;
  let both(p, q) = ext(p) + 8'(q);
  assign y = ext(a);
  assign z = both(a, b);
  always_comb w = 4'(sx(b));
endmodule
