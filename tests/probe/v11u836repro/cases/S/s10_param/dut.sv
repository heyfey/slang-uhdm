module top(output logic [3:0] y);
  (* k = "v" *) parameter P = 3;
  (* j *) localparam L = P + 1;
  assign y = L;
endmodule
