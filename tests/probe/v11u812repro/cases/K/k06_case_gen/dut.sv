module top #(parameter W = 1) (output int o);
  case (W)
    1: begin : c
      localparam p = 2'b11 + 2'b01;
      assign o = p;
    end
    default: begin : d
      assign o = 3;
    end
  endcase
endmodule
