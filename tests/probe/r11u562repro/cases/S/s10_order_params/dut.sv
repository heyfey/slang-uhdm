// § specparamIsLocalparam562
// parameter, specparam, localparam: declaration order
module top();
  parameter P = 4;
  specparam s = 2;
  localparam L = 1;
endmodule
