module top;
  class c;
    function int f();
      int data [4];
      int s = 0;
      int k;
      foreach (data[k]) s = s + k;
      return s;
    endfunction
  endclass
  int r;
  initial begin
    c o = new;
    r = o.f();
  end
endmodule
