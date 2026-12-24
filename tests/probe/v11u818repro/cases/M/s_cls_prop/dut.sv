module top;
  class c;
    int vals [4];
    function int f();
      int vals [3];
      int s = 0;
      foreach (vals[i]) s = s + vals[i];
      return s;
    endfunction
  endclass
  int r;
  initial begin
    c o = new;
    r = o.f();
  end
endmodule
