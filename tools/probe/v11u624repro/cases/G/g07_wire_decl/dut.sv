typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng #(parameter knob_t K = '{lanes: 2, seed: 8'h11}) (output logic [31:0] y);
  if (1) begin : b
    wire [31:0] w = K.lanes;
    assign y = w;
  end
endmodule
module top(output logic [31:0] y);
  eng u(.y(y));
endmodule
