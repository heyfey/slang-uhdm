interface bus #(parameter int unsigned DEPTH = 3);
  logic [7:0] o;
  if (1) begin : blk
    assign o = (DEPTH == 3) ? 8'd1 : 8'd2;
  end
endinterface
module top (output logic [7:0] q);
  bus b();
  assign q = b.o;
endmodule
