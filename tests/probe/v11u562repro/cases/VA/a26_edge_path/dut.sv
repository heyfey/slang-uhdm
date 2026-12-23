// § specparamIsLocalparam562 (verifier v11u562)
// edge-sensitive path with rise/fall specparams
module top(input clk, d, output q);
  reg r;
  always @(posedge clk) r <= d;
  assign q = r;
  specify
    specparam t1 = 1, t2 = 2;
    (posedge clk => (q +: d)) = (t1, t2);
  endspecify
endmodule
