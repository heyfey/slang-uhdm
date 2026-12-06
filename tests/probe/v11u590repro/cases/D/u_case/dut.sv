typedef logic [3:0] T;
module dut #(parameter int P = 1) (input logic [3:0] i, output logic [3:0] o);
  case (P)
    1: begin : g
      T w;
      assign o = i;
    end
    default: begin : h
      T v;
      assign o = ~i;
    end
  endcase
endmodule
