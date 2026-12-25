module top(input logic c, a, output logic y);
  (* k = "v" *) /* note */ always @(posedge c) y <= a;
endmodule
