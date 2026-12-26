// § std2023Default833 boundary: a `ref static` argument (1800-2023). slang reads it at 1800-2023; Surelog v2.3 rejects it (PA0207).
module top(output int o);
  int g;
  task automatic t(ref static int x); x = 5; endtask
  initial begin t(g); o = g; end
endmodule
