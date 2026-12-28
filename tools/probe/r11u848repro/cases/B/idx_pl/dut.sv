// task 848 grid B: place idx, name \abc
module top(input logic i, output logic o);
  localparam int \abc = 1;
  logic [1:0] v;
  assign v = {i, i};
  assign o = v[\abc ];
endmodule
