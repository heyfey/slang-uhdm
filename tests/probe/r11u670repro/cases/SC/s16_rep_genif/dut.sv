module top #(parameter P = 1) (input logic [7:0] c, output logic [3:0] e);
  if (P == 1) begin : g
    assign e = {2{c}}[11:8];
  end
endmodule
