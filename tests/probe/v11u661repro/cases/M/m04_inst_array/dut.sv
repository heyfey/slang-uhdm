module leaf(input logic k, output logic z);
  if (1) begin : blk
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z = st;
  end
endmodule
module top(input logic [1:0] k, output logic [1:0] z);
  leaf u[1:0] (.k(k), .z(z));
endmodule
