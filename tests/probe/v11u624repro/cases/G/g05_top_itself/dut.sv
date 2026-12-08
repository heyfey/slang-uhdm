typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module top #(parameter knob_t K = '{lanes: 2, seed: 8'h11}) (output logic [31:0] y);
  if (K.lanes > 1) begin : b
    assign y = K.lanes;
  end else begin : e
    assign y = '0;
  end
endmodule
