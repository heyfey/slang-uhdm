typedef struct packed { int unsigned lanes; logic [7:0] seed; } knob_t;
module eng #(parameter knob_t K = '{lanes: 2, seed: 8'h11}) (output logic [31:0] y [2]);
  for (genvar j = 0; j < 2; j++) begin : lp
    assign y[j] = K.lanes + j;
  end
endmodule
module top(output logic [31:0] y [2], output logic [31:0] z [2]);
  eng u(.y(y));
  eng #(.K('{lanes: 5, seed: 8'h1})) v(.y(z));
endmodule
