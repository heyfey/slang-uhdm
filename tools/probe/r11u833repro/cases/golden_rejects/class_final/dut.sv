// § std2023Default833 boundary: a `:final` class specifier (1800-2023). slang reads it at 1800-2023; Surelog v2.3 rejects it (PA0207).
module top(output int o);
  class :final D;
    int x = 2;
  endclass
  initial begin D d = new; o = d.x; end
endmodule
