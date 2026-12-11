module m #(parameter W = 4, parameter X = 0)
          (input logic i, output logic [3:0] o);
  localparam logic [W-2:0] T [0:1] = '{default: 3'h5};
  assign o = {1'b0, T[i]};
endmodule
module top(input logic i, output logic [3:0] o0);
  m u0(.i(i), .o(o0));
endmodule
