typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng #(parameter knob_t K = '{lanes: 2, seed: 8'h11}, parameter int SEL = 1) (output logic [31:0] y);
  case (SEL)
    1: begin : c1 assign y = K.lanes * 3; end
    default: begin : cd assign y = 0; end
  endcase
endmodule
module top(output logic [31:0] y);
  eng u(.y(y));
endmodule
