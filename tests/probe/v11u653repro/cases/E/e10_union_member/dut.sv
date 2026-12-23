module top(output logic [3:0] o);
  union packed { enum logic [1:0] {UM0, UM1} [1:0] m; logic [3:0] r; } un;
  assign un.r = 4'h5;
  assign o = un.r;
endmodule
