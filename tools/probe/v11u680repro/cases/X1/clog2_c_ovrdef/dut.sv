module m #(parameter W = 4, parameter logic [$clog2(W):0] T [0:1] = '{3'h1, 3'h2})
          (input logic i, output logic [3:0] o);
  
  assign o = {1'b0, T[i]};
endmodule
module top(input logic i, output logic [3:0] o0);
  m #(.T('{default: 4'h9})) u0(.i(i), .o(o0));
endmodule
