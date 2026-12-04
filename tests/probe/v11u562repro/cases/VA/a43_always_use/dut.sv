// § specparamIsLocalparam562 (verifier v11u562)
// specparam read in an always block
module top(input a, output reg [3:0] y);
  specparam d = 5;
  always @* y = d + a;
endmodule
