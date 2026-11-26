module top #(parameter bit En = 1'b1) (input logic [3:0] m [2], output logic [3:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = (En) ? m[i] : 4'hf;
  end
endmodule
