typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng #(parameter knob_t K = '{lanes: 2, seed: 8'h11}) (output logic [31:0] y);
  if (1) begin : a
    if (1) begin : b
      assign y = K.lanes << 1;
    end
  end
endmodule
module top(output logic [31:0] y);
  eng u(.y(y));
endmodule
