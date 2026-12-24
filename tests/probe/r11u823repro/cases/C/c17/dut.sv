class C;
  logic [7:0] q;
  function int f();
    return $bits(logic [3:0]);
  endfunction
endclass
module test;
endmodule
