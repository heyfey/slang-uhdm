class P #(int W = 4);
  function automatic int f(int x);
    logic [W-1:0] t;
    begin
      bit [W-1:0] u;
      u = x;
      t = u;
    end
    return t;
  endfunction
endclass
module dut(input int a, output int y);
  P #(8) p8;
  P #(2) p2;
  int z;
  initial begin
    p8 = new;
    p2 = new;
    z = p8.f(a) + p2.f(a);
  end
  assign y = z;
endmodule
