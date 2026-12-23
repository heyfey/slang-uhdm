// § specparamIsLocalparam562
// PATHPULSE$ with one value, no parentheses
module top(input a, output y);
  assign y = a;
  specify
    specparam PATHPULSE$ = 3;
    (a => y) = 1;
  endspecify
endmodule
