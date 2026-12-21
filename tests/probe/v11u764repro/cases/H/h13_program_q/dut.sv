package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
program top(output logic [3:0] o);
  initial o = pk::SD + pk::SO;
endprogram
