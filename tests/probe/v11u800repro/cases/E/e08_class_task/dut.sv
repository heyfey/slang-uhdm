package p;
  class C;
    task t();
      fork : cj join : cj
      fork : ca join_any
      fork join_none
    endtask
    function void g();
      fork : gn join_none : gn
    endfunction
  endclass
endpackage
module dut;
  import p::*;
  C c;
  initial begin c = new; c.t(); end
endmodule
