interface ifc #(parameter int N = 2);
  int d;
  if (N > 1) begin : G
    function automatic int f(int x);
      int t;
      begin
        int u;
        u = x;
        t = u;
      end
      return t;
    endfunction
  end
endinterface
module dut(input int a, output int y);
  ifc #(3) i0();
  assign y = i0.G.f(a);
endmodule
