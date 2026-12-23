module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module mid #(parameter logic [3:0] K = 4'b0001)(output logic y);
  if (K != 0) begin : g
    child u(.a(K[3:0]), .y(y));
  end
endmodule
module top(output logic [1:0] y);
  mid #(.K(4'b1001)) m0(.y(y[0]));
  mid m1(.y(y[1]));
endmodule
