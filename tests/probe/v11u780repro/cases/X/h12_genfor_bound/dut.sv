module top #(parameter int P = 5) (output logic [31:0] o);
  logic [31:0] v [8];
  for (genvar j = 0; j < (P ^ 3); j++) begin : gl
    assign v[j] = 32'd4 ^ 32'd1;
  end
  assign o = v[0];
endmodule
