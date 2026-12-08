typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng (output logic [31:0] y);
  localparam knob_t K = '{lanes: 6, seed: 8'h3};
  if (1) begin : b
    assign y = K.lanes - 1;
  end
endmodule
module top(output logic [31:0] y);
  eng u(.y(y));
endmodule
