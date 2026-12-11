module dec #(parameter int N = 4) (input logic [1:0] i, output logic [N-1:0] o);
  assign o = (N)'(1'b1 << i);
endmodule
module top (input logic [1:0] i, output logic [3:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    dec u (.i(i), .o(o[k]));
  end
endmodule
