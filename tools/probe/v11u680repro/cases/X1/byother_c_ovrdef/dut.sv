module m #(parameter W = 4, parameter logic [W-1:0] T0 [0:1] = '{4'h1, 4'h2}, parameter logic [W-1:0] T [0:1] = T0)
          (input logic i, output logic [3:0] o);
  
  assign o = T[i];
endmodule
module top(input logic i, output logic [3:0] o0);
  m #(.T('{default: 4'h9})) u0(.i(i), .o(o0));
endmodule
