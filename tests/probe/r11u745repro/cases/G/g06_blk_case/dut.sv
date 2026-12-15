module dut (output logic q);
  typedef struct packed { logic [1:0] sel; logic [3:0] addr; } pa_t;
  localparam pa_t PA [2] = '{'{sel: 2'd0, addr: 4'd1}, '{sel: 2'd0, addr: 4'd3}};
  if (1) begin : g
    case (PA[1] == 6'd3)
      1'b1: begin : hit assign q = 1; end
      default: begin : miss assign q = 0; end
    endcase
  end
endmodule
