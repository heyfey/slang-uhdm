// task 848 grid B: place range, name \abc
module top(input logic i, output logic o);
  localparam int \abc = 1;
  logic [\abc :0] v;
  assign v = {i, i};
  assign o = v[0];
endmodule
