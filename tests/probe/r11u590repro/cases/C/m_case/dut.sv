module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed {logic [3:0] a;} T;
  case (P)
    1'b1: begin : g
      T w;
      assign o = i;
    end
    default: begin : f
      assign o = 0;
    end
  endcase
endmodule
