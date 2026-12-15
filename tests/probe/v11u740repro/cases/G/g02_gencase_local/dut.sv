module dut #(parameter int W = 4) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [W-1:0] box_t;
  case (W)
    4: begin : g
      box_t v;
      assign v = a;
    end
    default: begin : h
      assign o = '0;
    end
  endcase
  assign o = g.v;
endmodule
