// task 848 grid B: place idx, name \9num
module top(input logic i, output logic o);
  localparam int \9num = 1;
  logic [1:0] v;
  assign v = {i, i};
  assign o = v[\9num ];
endmodule
