module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  case (P)
    8: begin : g
      assign o = v[0];
    end
    default: begin : h
      assign o = v[1];
    end
  endcase
endmodule
