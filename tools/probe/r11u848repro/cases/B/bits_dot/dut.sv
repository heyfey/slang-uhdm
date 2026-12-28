// task 848 grid B: place bits, name \a.b
module top(input logic i, output logic o);
  logic \a.b ;
  assign \a.b = i;
  assign o = i & ($bits(\a.b ) == 1);
endmodule
