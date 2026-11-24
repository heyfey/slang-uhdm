module top(output logic [39:0] o1, output logic [39:0] o2, output logic [39:0] o3, output logic [39:0] o4);
  assign o1 = 'sh80000000 + 0;
  assign o2 = 'sh80000000 >>> 1;
  assign o3 = {'h8000_0000};
  assign o4 = ~'h7FFFFFFF;
endmodule
