module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module mid #(parameter logic [7:0] K = 0)(output logic [1:0] y);
  child u [1:0] (.a(K[5:2]), .y(y));
endmodule
module top(output logic [3:0] y);
  mid #(.K(8'h5a)) m0(.y(y[1:0]));
  mid #(.K(8'ha5)) m1(.y(y[3:2]));
endmodule
