module top (output logic [7:0] o);
  typedef enum logic [1:0] {MA, MB, MC} mode_e;
  localparam mode_e MODE = MB;
  if (1) begin : blk
    assign o = (MODE == MB) ? 8'd1 : 8'd2;
  end
endmodule
