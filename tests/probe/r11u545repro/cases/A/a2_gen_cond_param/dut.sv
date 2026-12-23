module top #(parameter bit En = 1'b0) (input logic [3:0] m, output logic [3:0] o);
  if (1) begin : g
    assign o = (En) ? m : {4{1'b1}};
  end
endmodule
