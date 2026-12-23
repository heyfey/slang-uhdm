package p;
  class C;
    function int f();
      return $bits(4'h1);
    endfunction
  endclass
endpackage
module top(output logic [7:0] wa);
  assign wa = 0;
endmodule
