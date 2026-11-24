module top(output logic [19:0] a, output logic [19:0] b, output logic one, output logic [39:0] w,
           output logic [39:0] u, output logic [39:0] v);
  assign {a, b} = 'h80000000;
  assign one = 'h2;
  assign w = 'H8000_0000;
  assign u = 'h 80000000;
  assign v[39:0] = 'h80000000;
endmodule
