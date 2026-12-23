module m #(parameter W = 4, parameter logic [W:1] T [0:1] = '{4'h3, 4'h4})
          (input logic i, output logic [3:0] o);
  
  assign o = T[i];
endmodule
module top(input logic i, output logic [3:0] o0);
  m #(.T('{default: 4'h9})) u0(.i(i), .o(o0));
endmodule
