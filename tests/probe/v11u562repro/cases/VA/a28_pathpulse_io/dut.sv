// § specparamIsLocalparam562 (verifier v11u562)
// PATHPULSE$a$y = 3 beside an ordinary specparam
module top(input a, output y);
  assign y = a;
  specify
    specparam PATHPULSE$a$y = 3;
    specparam t = 1;
    (a => y) = t;
  endspecify
endmodule
