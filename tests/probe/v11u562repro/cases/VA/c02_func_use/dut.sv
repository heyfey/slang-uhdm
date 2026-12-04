// § specparamIsLocalparam562 (verifier v11u562)
// specparam read in a function
module top(input a, output [3:0] y);
  specparam d = 3;
  function automatic [3:0] f(input x);
    f = d + x;
  endfunction
  assign y = f(a);
endmodule
