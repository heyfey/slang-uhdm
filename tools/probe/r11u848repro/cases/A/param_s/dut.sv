// task 848 grid A: kind param, escaped name \$10
module top(input logic i, output logic o);
  localparam int \$10 = 3;
  assign o = i & (\$10 == 3);
endmodule
