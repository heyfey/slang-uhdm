class C;
  int v;
  function new();
    int r;
    r = v;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    v = r;
  endfunction
endclass
module dut(input int a, output int y);
  C c;
  initial begin c = new; end
  assign y = a;
endmodule
