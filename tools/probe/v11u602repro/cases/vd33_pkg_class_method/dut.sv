package pk;
  class Cls;
    function int mm();
      int la [2:-1];
      la[0] = 1;
      return la[0];
    endfunction
  endclass
endpackage
module top(output int o);
  initial begin
    pk::Cls c = new;
    o = c.mm();
  end
endmodule
