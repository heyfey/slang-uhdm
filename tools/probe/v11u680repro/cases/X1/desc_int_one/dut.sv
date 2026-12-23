module m #(parameter W = 4, parameter int T [1:0] = '{5, 6})
          (input logic i, output logic [3:0] o);
  
  assign o = T[i][3:0];
endmodule
module top(input logic i, output logic [3:0] o0);
  m #(.T('{13, 14})) u0(.i(i), .o(o0));
endmodule
