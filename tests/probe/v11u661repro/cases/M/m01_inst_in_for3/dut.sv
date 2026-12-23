module leaf(input logic k, output logic z);
  if (1) begin : blk
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z = st;
  end
endmodule
module top(input logic k, output logic [2:0] z);
  for (genvar j = 0; j < 3; j++) begin : lp
    leaf u(.k(k), .z(z[j]));
  end
endmodule
