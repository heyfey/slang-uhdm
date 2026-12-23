typedef bit [7:0] b_t;
module top #(parameter b_t P = 8'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    assign o[i] = P[i];
  end
endmodule
