module top(output logic c1, output logic c2, output logic c3, output logic c4,
           output logic c5, output logic c6, output logic c7, output logic c8,
           output logic c9, output logic c10);
  localparam int M = -1;
  assign c1 = ('shFFFFFFFF == -1);
  assign c2 = ('sh80000000 < 0);
  assign c3 = ('shFFFFFFFF != 32'hFFFFFFFF);
  assign c4 = ('so37777777777 >= 0);
  assign c5 = ('sb11111111111111111111111111111111 == -1);
  assign c6 = (-1 == 'shFFFFFFFF);
  assign c7 = ('shFFFFFFFF > 'sh7FFFFFFF);
  assign c8 = ('shFFFFFFFF == M);
  assign c9 = ('shFFFFFFFF <= -2);
  assign c10 = ('sh80000000 == 64'hFFFFFFFF80000000);
endmodule
