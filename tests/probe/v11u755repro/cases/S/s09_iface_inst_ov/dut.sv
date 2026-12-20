interface ifc #(parameter int A = 1, parameter bit B = 1);
  localparam bit X = A && B;
  logic s;
endinterface
module top (output logic o);
  ifc #(.A(0)) u_i ();
  assign o = u_i.s;
endmodule
