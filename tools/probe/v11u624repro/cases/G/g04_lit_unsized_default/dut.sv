typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng #(parameter knob_t K = '{lanes: 4, seed: 0}) (output logic [7:0] y);
  if (1) begin : b
    assign y = K.seed + 1;
  end
endmodule
module top(output logic [7:0] y);
  eng u(.y(y));
endmodule
