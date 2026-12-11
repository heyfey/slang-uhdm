module top #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] o);
  for (genvar i = 0; i < 8; i++) begin : g
    logic x;
    wire w;
    assign x = 1'b1;
    assign w = 1'b0;
    assign o[i] = x ^ w;
  end
endmodule
