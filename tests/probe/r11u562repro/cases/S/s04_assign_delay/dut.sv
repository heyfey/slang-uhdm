// § specparamIsLocalparam562
// a specparam read as a continuous-assignment delay
module top(input a, output y);
  specparam d = 3;
  assign #d y = a;
endmodule
