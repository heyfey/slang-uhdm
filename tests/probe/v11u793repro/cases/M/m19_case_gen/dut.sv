localparam D = 6;
module dut;
  case (1)
    1: begin : c
      logic [D-1:0] r;
    end
    default: begin : d
      logic a;
    end
  endcase
endmodule
