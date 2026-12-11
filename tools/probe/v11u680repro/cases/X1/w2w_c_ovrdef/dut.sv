module m #(parameter W = 4, parameter logic [2*W-1:W] T [1:0] = '{4'h5, 4'h6})
          (input logic i, output logic [3:0] o);
  
  assign o = T[i];
endmodule
module top(input logic i, output logic [3:0] o0);
  m #(.T('{default: 4'h9})) u0(.i(i), .o(o0));
endmodule
