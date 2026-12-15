module dut #(parameter int K = 1) (input logic [3:0] a, output logic [3:0] o);
  typedef logic [3:0] box_t;
  case (K)
    1: begin : g
      box_t v;
      assign v = a;
    end
    default: begin : h
      assign o = a;
    end
  endcase
  assign o = g.v;
endmodule
