module dut (output logic q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t P = '{sel: 2'd0, addr: 4'd2};
  if (P == 6'd2) begin : hit
    assign q = 1'b1;
  end else begin : miss
    assign q = 1'b0;
  end
endmodule
