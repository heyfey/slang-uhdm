module leaf #(parameter int unsigned DEPTH = 3) (output logic [7:0] o);
  if (1) begin : blk
    assign o = (DEPTH == 3) ? 8'd1 : 8'd2;
  end
endmodule
module top (output logic [7:0] o1, output logic [7:0] o2);
  leaf l1(.o(o1));
  leaf #(.DEPTH(5)) l2(.o(o2));
endmodule
