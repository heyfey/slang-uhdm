module top(input logic c, a, output logic y);
  (*
     k = "v",
     j
  *)
  always @(posedge c)
    y <= a;
endmodule
