module top(output logic [7:0] o);
  enum logic [3:0] {SZ0 = 'h1, SZ1 = 'h3} sv;
  logic [SZ1:0][SZ0:0] arr;
  assign sv = SZ0;
  assign arr = '1;
  assign o = arr;
endmodule
