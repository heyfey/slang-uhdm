class C;
  integer x;
  function void set(integer x);
    this.x = x;
  endfunction
endclass
module top(input a, output o);
  assign o = a;
endmodule
