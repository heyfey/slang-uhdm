module top #(parameter int P = 1) (input logic c, output logic o);
  case (P)
    1: begin : g
      enum logic {A, B} s;
      assign s = c ? A : B;
      assign o = s;
    end
    default: begin : d
      assign o = c;
    end
  endcase
endmodule
