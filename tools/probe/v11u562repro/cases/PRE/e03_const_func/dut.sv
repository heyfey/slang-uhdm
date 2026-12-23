// § specparamIsLocalparam562 (verifier v11u562)
// pre-existing: the localparam control is NOT_EQUAL too
module top(input a, output y);
  function automatic integer f(input integer x);
    return x * 2;
  endfunction
  specparam d = f(3);
  assign y = a;
endmodule
