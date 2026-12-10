module top #(parameter int SEL = 1) (input logic k, output logic z);
  case (SEL)
    0: begin : c0
      assign z = 1'b0;
    end
    1: begin : c1
      enum bit {LO, HI} p;
      assign p = k ? HI : LO;
      assign z = p;
    end
    default: begin : cd
      assign z = 1'b1;
    end
  endcase
endmodule
