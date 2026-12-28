// task 848 grid A: kind param, escaped name \a[0]
module top(input logic i, output logic o);
  localparam int \a[0] = 3;
  assign o = i & (\a[0] == 3);
endmodule
