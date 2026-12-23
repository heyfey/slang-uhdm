// § specparamIsLocalparam562 (verifier v11u562)
// specparam, wire and localparam on one line; spans of the later objects
module top(input a, output y);
  specparam d = 1; wire w = a; localparam L = 2;
  wire v = w;
  assign y = v;
endmodule
