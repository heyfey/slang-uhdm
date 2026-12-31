module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  case (P)
    8: begin : g
      assign o = v[3:0];
    end
    default: ;
  endcase
endmodule
