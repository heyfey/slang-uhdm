typedef struct packed {logic [3:0] a;} T;
module dut #(parameter bit P = 1'b1) (input logic [3:0] i, output logic [3:0] o);
  case (P)
    1'b0: begin : g
      assign o = ~i;
    end
    default: begin : g
      T w;
      assign o = i;
    end
  endcase
endmodule
