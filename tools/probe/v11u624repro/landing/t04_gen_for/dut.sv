typedef struct packed { int unsigned lanes; logic [7:0] seed; } hk_t;
module top #(parameter hk_t HK = '{lanes: 2, seed: 8'h11}) (output logic [1:0][31:0] y);
  for (genvar g = 0; g < 2; g++) begin : b
    assign y[g] = HK.lanes;
  end
endmodule
