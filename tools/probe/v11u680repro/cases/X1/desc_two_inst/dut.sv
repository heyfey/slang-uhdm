module m #(parameter W = 4, parameter logic [W-1:0] T [1:0] = '{4'h5, 4'h6})
          (input logic i, output logic [3:0] o);
  
  assign o = T[i];
endmodule
module top(input logic i, output logic [3:0] o0, output logic [3:0] o1);
  m #(.T('{4'hD, 4'hE})) u0(.i(i), .o(o0));
  m u1(.i(i), .o(o1));
endmodule
