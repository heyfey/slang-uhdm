package p;
  function automatic int f();
    return $bits(4'h1);
  endfunction
endpackage
module top import p::*; (output logic [7:0] wa);
  always_comb wa = f();
endmodule
