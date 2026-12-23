function automatic int uf(int a = 1, int b = 2); return a + b; endfunction
module top;
  int r, s;
  initial begin
    r = $unit::uf(, 3);
    s = uf(, 4);
  end
endmodule
