module leaf(input logic k, output logic z);
  if (1) begin : blk
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z = st;
  end
endmodule
module mid(input logic k, output logic z);
  if (1) begin : wrap
    leaf u(.k(k), .z(z));
  end
endmodule
module top(input logic k, output logic [1:0] z);
  for (genvar j = 0; j < 2; j++) begin : lp
    mid m(.k(k), .z(z[j]));
  end
endmodule
