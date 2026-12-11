module m #(parameter W = 4, parameter X = 0)
          (input logic i, output logic [3:0] o);
  localparam logic [W-1:0] T [0:1] = '{4'hB, 4'hC};
  assign o = T[i];
endmodule
module top(input logic i, output logic [3:0] o0);
  m u0(.i(i), .o(o0));
endmodule
