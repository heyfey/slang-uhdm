package p;
  function automatic int f();
    return $bits(4'h1);
  endfunction
endpackage
module top(output logic [7:0] wa);
  always_comb wa = p::f();
endmodule
