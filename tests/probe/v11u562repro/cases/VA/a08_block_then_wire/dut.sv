// § specparamIsLocalparam562 (verifier v11u562)
// specify specparam, then a wire and a localparam after the block
module top(input a, output y);
  specify
    specparam t1 = 2, t2 = 3;
    (a => y) = (t1, t2);
  endspecify
  wire w = a;
  assign y = w;
  localparam L = 7;
endmodule
