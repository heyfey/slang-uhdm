// § specparamIsLocalparam562 (verifier v11u562)
// specparam read as a continuous-assignment value
module top(input a, output [3:0] y);
  specparam d = 5;
  assign y = d;
endmodule
