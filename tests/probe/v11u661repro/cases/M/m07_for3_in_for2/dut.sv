module leaf(input logic k, output logic [2:0] z);
  for (genvar n = 0; n < 3; n++) begin : it
    enum logic [1:0] {RED = 2'd1, GRN = 'h2} st;
    assign st = k ? GRN : RED;
    assign z[n] = st[0];
  end
endmodule
module top(input logic k, output logic [5:0] z);
  for (genvar j = 0; j < 2; j++) begin : lp
    leaf u(.k(k), .z(z[3*j+:3]));
  end
endmodule
