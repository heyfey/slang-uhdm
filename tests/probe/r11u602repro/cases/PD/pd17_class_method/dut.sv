class C;
  function int f(input int k);
    reg [3:0] la [1:-1];
    la[0] = 1;
    return k + la[0];
  endfunction
endclass
module top(output int o);
  initial begin
    C c = new;
    o = c.f(0);
  end
endmodule
