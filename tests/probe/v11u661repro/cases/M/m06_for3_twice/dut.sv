module leaf(input logic k, output logic [2:0] z);
  for (genvar n = 0; n < 3; n++) begin : it
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z[n] = st;
  end
endmodule
module top(input logic k, output logic [5:0] z);
  leaf u0(.k(k), .z(z[2:0]));
  leaf u1(.k(k), .z(z[5:3]));
endmodule
