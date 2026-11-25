class c;
  function int f(int x);
    localparam int A = 3;
    return x + A;
  endfunction
endclass
module top(output int y);
  c h;
  initial begin h = new; y = h.f(1); end
endmodule
