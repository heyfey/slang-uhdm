module dut(input int a, output int y);
  class M;
    task automatic t(input int x, output int o);
      int k;
      @(x) begin
        int e;
        e = x;
        k = e;
      end
      o = k;
    endtask
    function automatic M self();
      M h;
      h = this;
      return h;
    endfunction
  endclass
  M m;
  int z;
  initial begin
    m = new;
    m.t(a, z);
  end
  assign y = z;
endmodule
