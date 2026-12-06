program prg(output logic o);
  localparam bit [1:-1] P = 3'b101;
  initial o = P[0];
endprogram
