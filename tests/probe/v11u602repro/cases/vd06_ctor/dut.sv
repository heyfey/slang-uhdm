module top(output int o);
  class Cls;
    int x;
    function new();
      int la [2:-1];
      la[0] = 1;
      x = la[0];
    endfunction
  endclass
  initial begin
    Cls c = new;
    o = c.x;
  end
endmodule
