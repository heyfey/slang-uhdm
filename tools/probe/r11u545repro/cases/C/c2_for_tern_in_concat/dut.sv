module top #(parameter bit En = 1'b0) (input logic [3:0] m [2], input logic [1:0] w, output logic [4:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = {w[i], (En) ? m[i] : {4{1'b1}}};
  end
endmodule
