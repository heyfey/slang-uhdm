module leaf(input logic k, output logic z);
  if (1) begin : blk
    enum logic {RED, GRN} st;
    assign st = k ? GRN : RED;
    assign z = st;
  end
endmodule
module top #(parameter bit EN = 1) (input logic k, output logic z);
  if (EN) begin : on
    leaf u(.k(k), .z(z));
  end else begin : off
    assign z = 1'b0;
  end
endmodule
