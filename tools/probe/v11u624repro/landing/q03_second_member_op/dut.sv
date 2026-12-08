typedef struct packed { int unsigned lanes; logic [7:0] seed; } hk_t;
module top #(parameter hk_t HK = '{lanes: 2, seed: 8'h11}) (output logic [31:0] y);
  if (1) begin : b
    assign y = HK.seed + 8'd1;
  end
endmodule
