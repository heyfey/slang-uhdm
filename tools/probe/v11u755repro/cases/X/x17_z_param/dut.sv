module child #(parameter int A = 1, parameter bit B = 1) (output logic o);
  localparam logic [1:0] P = 2'bz1;
  localparam bit X = P && 1'b1;
  assign o = B;
endmodule
module top (output logic o);
  child u_c (.o(o));
endmodule
