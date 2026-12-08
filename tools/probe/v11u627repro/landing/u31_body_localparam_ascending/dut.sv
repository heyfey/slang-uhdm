module top (output logic o);
  localparam type T = struct packed { logic [3:0] op; logic [7:0] a; };
  T [0:3] x;
  assign x = '0;
  assign o = x[1].op[0];
endmodule
