package p;
  class c;
    function logic [2:0] f;
      input logic [7:0] v;
      logic [2:0] e;
      logic [2:0] r;
      e[0] = v[0];
      r = e;
      return r;
    endfunction
  endclass
endpackage
module dut; import p::*; c o; endmodule
