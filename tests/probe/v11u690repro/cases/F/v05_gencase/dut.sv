module top #(parameter int K = 2) (output logic o);
  case (K)
    2: begin : c
      localparam bit H = K > 1;
      assign o = H;
    end
    default: begin : d
      assign o = 1'b0;
    end
  endcase
endmodule
