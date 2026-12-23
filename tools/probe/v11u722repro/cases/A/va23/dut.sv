typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module leaf #(parameter s_t P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam logic [3:0][1:0] T = {4'ha, 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
