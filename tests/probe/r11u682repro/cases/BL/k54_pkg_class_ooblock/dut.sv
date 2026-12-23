package p;
  class C;
    extern function int f();
  endclass
  function int C::f();
    return $bits(4'h1);
  endfunction
endpackage
module top(output logic [7:0] wa);
  assign wa = 0;
endmodule
