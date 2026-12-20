package pk;
  typedef enum logic [3:0] { RN, RD, RC } act_e;
endpackage
module child import pk::*; #(parameter act_e A = RD) (output logic [2:0] o);
  localparam bit W = A != RN;
  localparam bit U = W && (A != RD);
  assign o = {W, U, 1'b0};
endmodule
module top (output logic [2:0] o);
  child u_c (.o(o));
endmodule
