// task 848 grid B: place range, name \a.b
module top(input logic i, output logic o);
  localparam int \a.b = 1;
  logic [\a.b :0] v;
  assign v = {i, i};
  assign o = v[0];
endmodule
