// task 848 grid B: place bits, name \9num
module top(input logic i, output logic o);
  logic \9num ;
  assign \9num = i;
  assign o = i & ($bits(\9num ) == 1);
endmodule
