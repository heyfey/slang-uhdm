class D;
  int x, y;
  covergroup cg;
    coverpoint x;
  endgroup
  function new();
    cg = new;
    y = 2;
  endfunction
endclass
module top;
  D o;
  initial o = new;
endmodule
