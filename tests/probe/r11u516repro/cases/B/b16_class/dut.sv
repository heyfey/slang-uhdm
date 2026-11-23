package p;
  class c;
    logic [3:0][7:0] pk;
    function int f(); return $bits(pk[1]); endfunction
  endclass
endpackage
module top(output int o);
  assign o = 1;
endmodule
