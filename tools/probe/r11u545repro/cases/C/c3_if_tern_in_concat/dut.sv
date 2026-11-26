module top #(parameter bit En = 1'b0) (input logic [3:0] m, input logic w, output logic [4:0] o);
  if (1) begin : g
    assign o = {w, (En) ? m : {4{1'b1}}};
  end
endmodule
