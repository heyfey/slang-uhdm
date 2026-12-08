module dut #(parameter int M = 2) (output logic [7:0] o);
  case (M)
    1: begin : c1 logic [7:0] q; assign q = 8'd0; end
    default: begin : cd
      logic [7:0] q;
      assign q = 1'b0 ? 8'd5 : 8'd6;
    end
  endcase
endmodule
