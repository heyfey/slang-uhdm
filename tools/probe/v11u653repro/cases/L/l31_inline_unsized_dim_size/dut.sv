module top(output logic [7:0] o);
  enum logic [3:0] {SZ0 = 'h2, SZ1 = 'h4} sv;
  logic [SZ1-1:0] arr;
  logic [SZ0:0] arr2;
  assign sv = SZ0;
  assign arr = '1;
  assign arr2 = '0;
  assign o = {1'b0, arr2, arr};
endmodule
