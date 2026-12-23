// § specparamIsLocalparam562
// a specify specparam as a timing-check limit
module top(input clk, d);
  specify
    specparam tsu = 4;
    $setup(d, posedge clk, tsu);
  endspecify
endmodule
