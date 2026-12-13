typedef struct packed { logic [11:0] hdr; logic [2:0] pay; } upk_t;
module sink #(parameter int WID = 1) (input logic [WID-1:0] d_i, output logic [31:0] q_o);
  assign q_o = 32'(d_i);
endmodule
module top (input upk_t [2:0] pv, output logic [7:0][31:0] o);
  sink #(.WID($bits(pv[0].hdr))) u0 (.d_i('0), .q_o(o[0]));
endmodule
