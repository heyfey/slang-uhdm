// task 848 grid B: place idx, name \a.b
module top(input logic i, output logic o);
  localparam int \a.b = 1;
  logic [1:0] v;
  assign v = {i, i};
  assign o = v[\a.b ];
endmodule
