module dut (output logic q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t PA [2] = '{'{sel: 2'd0, addr: 4'd1}, '{sel: 2'd0, addr: 4'd3}};
  if (1) begin : g
    if (PA[1] == 6'd2) begin : hit assign q = 1; end
    else if (PA[0] == 6'd1) begin : hit2 assign q = 0; end
    else begin : miss assign q = 0; end
  end
endmodule
