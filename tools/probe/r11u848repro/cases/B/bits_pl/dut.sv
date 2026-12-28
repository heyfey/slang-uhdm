// task 848 grid B: place bits, name \abc
module top(input logic i, output logic o);
  logic \abc ;
  assign \abc = i;
  assign o = i & ($bits(\abc ) == 1);
endmodule
