module top(output int o);
  class Cls;
    extern function int mm();
  endclass
  function int Cls::mm();
    int la [2:-1];
    la[0] = 1;
    return la[0];
  endfunction
  initial begin
    Cls c = new;
    o = c.mm();
  end
endmodule
