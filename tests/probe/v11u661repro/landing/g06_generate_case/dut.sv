module top(input logic clk, input logic [3:0] d, output logic o);
  parameter int SEL = 1;
  case (SEL)
    0: begin : g
      enum logic {A0, B0} st;
      assign st = d[0] ? B0 : A0;
    end
    default: begin : g
      enum logic [1:0] {A1, B1, C1} st;
      assign st = d[1] ? C1 : A1;
    end
  endcase
  assign o = (g.st == g.C1);
endmodule
