class c;
  int f [4];
endclass
module dut (output int q);
  c h;
  initial begin
    h = new;
    foreach (h.f[i]) h.f[i] = i;
  end
  assign q = 0;
endmodule
