module top();
  logic [7:0] v;
  logic [3:0] r;
  initial r = (v[3:0] += 1);
endmodule
