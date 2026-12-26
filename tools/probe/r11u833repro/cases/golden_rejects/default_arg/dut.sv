// § std2023Default833 boundary: `default` constructor arguments (1800-2023). slang reads them at 1800-2023; Surelog v2.3 rejects them (PA0207).
module top(output int o);
  class B;
    int v;
    function new(int a = 3); v = a; endfunction
  endclass
  class D extends B;
    function new(default); super.new(default); endfunction
  endclass
  initial begin D d = new; o = d.v; end
endmodule
