// § specparamIsLocalparam562
// parameter, specify specparam, localparam: tree order
module top(input a, output y);
  parameter P = 1;
  assign y = a;
  specify
    specparam s = 2;
    (a => y) = s;
  endspecify
  localparam L = 3;
endmodule
