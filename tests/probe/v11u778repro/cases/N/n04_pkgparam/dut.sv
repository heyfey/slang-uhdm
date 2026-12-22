package cfg;
  localparam int unsigned DEPTH = 3;
endpackage
module top (output logic [7:0] o);
  if (1) begin : blk
    assign o = (cfg::DEPTH == 3) ? 8'd1 : 8'd2;
  end
endmodule
