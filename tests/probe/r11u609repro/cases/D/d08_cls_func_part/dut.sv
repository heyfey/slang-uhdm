package p;
  class c;
    function logic [7:0] f(logic [7:0] a);
      logic [7:0] val;
      val[3:0] = a[3:0];
      val[7:4] = a[7:4];
      return val;
    endfunction
  endclass
endpackage
module dut; import p::*; c o; endmodule
