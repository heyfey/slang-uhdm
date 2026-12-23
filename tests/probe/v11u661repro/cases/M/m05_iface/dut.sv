interface ifc(input logic k);
  logic z;
  if (1) begin : blk
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z = st;
  end
endinterface
module top(input logic k, output logic [1:0] z);
  for (genvar j = 0; j < 2; j++) begin : lp
    ifc i(.k(k));
    assign z[j] = i.z;
  end
endmodule
