typedef struct packed { logic [15:0] a; logic [15:0] b; } s_t;
parameter bit [31:0] TCM = 'hFFFF0000;
module l0 #(parameter s_t P0 = '0) (output logic [31:0] o); assign o = P0; endmodule
module top(output logic [31:0] o); l0 #(.P0(TCM)) u(.o(o)); endmodule
