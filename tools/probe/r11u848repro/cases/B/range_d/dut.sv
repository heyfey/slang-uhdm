// task 848 grid B: place range, name \9num
module top(input logic i, output logic o);
  localparam int \9num = 1;
  logic [\9num :0] v;
  assign v = {i, i};
  assign o = v[0];
endmodule
